#Include "Average.ch"
#Include "Protheus.ch"    
#Include "AP5MAIL.CH" 
#Include "NFEExcel.ch"

/*------------------------------------------------------------------------------------
Funcao      : expNFEExcel
Parametros  : pProcesso - nº do processo que será exportado para XLS
Retorno     : 
Objetivos   : Exportar um determinado processo para uma planilha XLS, com formatação  
              pré-definida.
Autor       : Anderson Soares Toledo
Data/Hora   : 30/10/08
Revisao     : WFS 13/08/09 - o processamento antes executado no diretório SmartClient(getClientDir())
              passou a ser executado no diretório temporário do usuário (GetTempPath())
Obs.        : Maiores informações consultar EF - Nota Fiscal Eletrônica
*------------------------------------------------------------------------------------*/
Function expNFEExcel(pProcesso)
   Local aOrd     := {} //armazena as informações das tabelas que terão indices alterados
   Local aInvoice := {} //armazena todas as invoices encontradas no processo
   Local lAdicao  := .F.//flag para verificar se o processo já possui adições 
   Local i,j              //contador
   Local cBody          //Mensagem que será enviada no email com a planilha para o despachante
   //Private cMV_DESC := ""// DFS - Parametro para escolher o tipo de descrição na imp/exp de excel
   Private cMV_DESC := If(ValType(EasyGParam("MV_AVG0194",,"0")) == "N", AllTrim(Str(EasyGParam("MV_AVG0194",,"0"))), EasyGParam("MV_AVG0194",,"0"))  //RMD - 11/12/2012
   //JVR - 03/02/2010 - utilizado no ponto de entrada
   Private aAltDadosXLS := {}
   
   Private aHeader[0],aCampos := {}
   Private cNomeFile         //armazena o arquivo da work WKEXCEL
   Private aEstru := {}      //estrutura da work WKEXCEL
  
  //Variaveis com o conteudo alterado pela função showDLGEmail   
   Private cNomeXLS := pProcesso+space(50-len(pProcesso)) //Nome do XLS que será criado      
   Private cDestXLS := GetTempPath()+space(150-Len(GetTempPath())) //Caminho de onde será salvo o XLS, tamanho total 150 caracteres                  
   Private cEmailDesp                                     //Email do Despachante
   Private cEmailCC   := space(100)                       //Email que será enviado Cópia
   Private cAssunto                                       //Assunto do Email             
   Private cFrom                                          //Email do Remetente
   //ISS - 13/12/10 - Variável necessária para validar a existencia de geração de nota fiscal de despesa no sistema.
   PRIVATE lCposNFDesp := (SWD->(FIELDPOS("WD_B1_COD")) # 0 .And. SWD->(FIELDPOS("WD_DOC")) # 0 .And. SWD->(FIELDPOS("WD_SERIE")) # 0;                   //NCF - Campos da Nota Fiscal de Despesas
                          .And. SWD->(FIELDPOS("WD_ESPECIE")) # 0 .And. SWD->(FIELDPOS("WD_EMISSAO")) # 0 .AND. SWD->(FIELDPOS("WD_B1_QTDE")) # 0;
                          .And. SWD->(FIELDPOS("WD_TIPONFD")) # 0)
   Private cTempDbf := GetTempPath() + CriaTrab(,.F.) + "\"  //RMD - 11/12/2012
 
   //Verifica se existe a macro no remote
   If !ExistFile()
      return .F.
   EndIf
        
   If ExisteNF(pProcesso)
      Alert(StrTran(STR0001,"###",alltrim(pProcesso))) //"O processo ### já existe Nota Fiscal"
      return .F.   
   EndIf
   
   If Empty(Trim(cMV_DESC)) //LGS-14/08/2014
   	  cMV_DESC := "0"
   	  PutMV("MV_AVG0194","0")
   EndIf
   
   aOrd := SaveOrd({"SW8","SW9","SB1","SA2","SAH","SWP","EIJ","SY8","SJR","SX3",;
                    "SJC","SWZ","SW7","SYD","SJZ","SJP","SJY","SY6","SJ8","SJ6"})
                                                
   SW8->(dbSetOrder(1)) //W8_FILIAL+W8_HAWB+W8_INVOICE+W8_FORN+W8_FORLOJ   // GFP - 04/11/2014
   SW9->(dbSetOrder(3)) //W9_FILIAL+W9_HAWB
   
   SW9->(dbSeek(xFilial("SW9")+pProcesso))

   //Armazena todas invoices encontradas no processo
   While SW9->W9_HAWB == pProcesso
      If aScan(aInvoice, {|x| x == SW9->W9_INVOICE}) == 0
         aAdd(aInvoice,SW9->W9_INVOICE)
      EndIf
      SW9->(dbSkip())
   EndDo

   If len(aInvoice) == 0
      Alert(STR0002) // "Não existe invoice para este processo."
      RestOrd(aOrd)
      Return .F.
   EndIf

   //Verifica se já existem Adições no processo
   for i := 1 to len(aInvoice)
      SW8->(dbSeek(xFilial("SW8")+pProcesso+aInvoice[i]))  // GFP - 04/11/2014
      While SW8->(!EOF()) .And. SW8->W8_HAWB == pProcesso .And. SW8->W8_INVOICE == aInvoice[i]
         If !Empty(SW8->W8_ADICAO) .And. !Empty(SW8->W8_SEQ_ADI)
            lAdicao := .T.
            exit
         EndIf
         SW8->(dbSkip())
      EndDo
   next

   //Alerta o usuário a existencia de adições, e pergunta se deseja prosseguir
   if lAdicao
      If !ApMsgYesNo(STR0003)//"Existem itens que possuem adições, deseja gerar a planilha?"   
         RestOrd(aOrd)
         Return .F.
      EndIf
   EndIf
                                                         
   //Obtem estrutura da work
   aEstru := CriaEstru("E")
   
   cNomeFile := E_CriaTrab(,aEstru,"WKEXCEL")
   
   SW6->(dbSetOrder(1))
   SB1->(dbSetOrder(1))
   SA2->(dbSetOrder(1))               
   SAH->(dbSetOrder(1))
   SWP->(dbSetOrder(1))                         
   EIJ->(dbSetOrder(1))
   SY8->(dbSetOrder(1))
   SJR->(dbSetOrder(1))
   SX3->(dbSetOrder(2))
   SJC->(dbSetOrder(1))
   SJZ->(dbSetOrder(1)) 
   SJP->(dbSetOrder(1))
   SJY->(dbSetOrder(1))  
   SW9->(dbSetOrder(1))           
   SY6->(dbSetOrder(1))
   SY8->(dbSetOrder(1))   
   SJ6->(dbSetOrder(1))
                       
   for i := 1 to len(aInvoice)
      SW8->(dbSeek(xFilial("SW8")+pProcesso+aInvoice[i]))   // GFP - 04/11/2014
      
      While SW8->(!EOF()) .And. SW8->W8_HAWB == pProcesso .And. SW8->W8_INVOICE == aInvoice[i]
         RecLock("WKEXCEL",.T.)
            
            WKEXCEL->WK_HAWB    := pProcesso
            
            SB1->(dbSeek(xFilial("SB1")+AvKey(SW8->W8_COD_I,"B1_COD")))            
            Do Case //DFS - Tratamento para escolher o tipo de descrição na imp/exp excel no desembaraço
            Case cMV_DESC == "0" 
               WKEXCEL->WK_DESC_I  := SB1->B1_DESC  //DFS - 21/04/10 - Pega a descricao resumida
            Case cMV_DESC == "1"      
               WKEXCEL->WK_DESC_I  := StrTran(SB1->(MSMM(B1_DESC_I, TAMSX3("B1_VM_I")[1] ,,,LERMEMO)), ENTER, " ")  //DFS - 21/04/10 - Pega a descricao em Ingles
            Case cMV_DESC == "2"
               WKEXCEL->WK_DESC_I  := SB1->(MSMM(B1_DESC_GI,TAMSX3("B1_VM_GI")[1],,,LERMEMO))  //DFS - 21/04/10 - Pega a descricao da LI
            Case cMV_DESC == "3"
               WKEXCEL->WK_DESC_I  := SB1->(MSMM(B1_DESC_P, TAMSX3("B1_VM_P")[1],,,LERMEMO))   //DFS - 21/04/10 - Pega a descricao em Portugues
            EndCase

            WKEXCEL->WK_COD_I   := SB1->B1_COD //CCH - 09/09/09 - Inclusão do código do item na planilha Excel exportada.
            WKEXCEL->WK_NCM     := SW8->W8_TEC
            WKEXCEL->WK_EX_NCM  := SW8->W8_EX_NCM
            WKEXCEL->WK_EX_NBM  := SW8->W8_EX_NBM                                                                       
            
            SA2->(dbSeek(xFilial("SA2")+AvKey(SW8->W8_FABR,"A2_COD")+EICRetLoja("SW8","W8_FABLOJ")))
            WKEXCEL->WK_FABR    := SA2->A2_NOME
            
            WKEXCEL->WK_INVOICE := SW8->W8_INVOICE
            
            SA2->(dbSeek(xFilial("SA2")+AvKey(SW8->W8_FORN,"A2_COD")+EICRetLoja("SW8","W8_FABLOJ")))
            WKEXCEL->WK_FORN    := SA2->A2_NOME
            WKEXCEL->WK_CODFORN := SW8->W8_FORN
            IF EICLOJA()
               WKEXCEL->WK_LOJFORN := SW8->W8_FORLOJ
            ENDIF
            SAH->(dbSeek(xFilial("SAH")+AvKey(SW8->W8_UNID,"AH_UNIMED")))

            If !Empty(SW8->W8_UNID)
               WKEXCEL->WK_UNID    := alltrim(SW8->W8_UNID)+"-"+alltrim(SAH->AH_UMRES)
            EndIF   
            
            WKEXCEL->WK_QTDE    := SW8->W8_QTDE
            WKEXCEL->WK_PRECO   := SW8->W8_PRECO     
            WKEXCEL->WK_PEDIDO  := SW8->W8_PO_NUM
            WKEXCEL->WK_POSICAO := SW8->W8_POSICAO
            WKEXCEL->WK_PGI_NUM := SW8->W8_PGI_NUM
             
            //TDF 06/12/2010 - ACRESCENTA O HAWB NA CHAVE DE BUSCA                                 
            SW9->(dbSeek(xFilial("SW9")+AvKey(SW8->W8_INVOICE,"W9_INVOICE")+AvKey(SW8->W8_FORN,"W9_FORN")+EICRetLoja("SW8","W8_FORLOJ")+AvKey(SW8->W8_HAWB,"W9_HAWB")))
            WKEXCEL->WK_INCOTER := SW9->W9_INCOTER
            WKEXCEL->WK_MOEDA   := SW9->W9_MOE_FOB
            WKEXCEL->WK_ADICAO  := SW8->W8_ADICAO
            WKEXCEL->WK_SEQ_ADI := SW8->W8_SEQ_ADI
            
            //Ponto de entrada para personalizar os dados exportados na work
            If EasyEntryPoint("NFEEXCEL")
               ExecBlock("NFEEXCEL",.F.,.F.,"EXPDADOS")
            EndIf
             
            //JVR - 03/02/10
            aAltDadosXLS := {}
            If(EasyEntryPoint("NFEEXCEL"),Execblock("NFEEXCEL",.F.,.F.,"DADOSXLS"),)//JVR - 02/02/2010 - Permite alterar o conteudo da Work.
            For j:=1 to Len(aAltDadosXLS)
               If WKEXCEL->(FieldPos(aAltDadosXLS[j][1])) > 0 .and. chkfile(aAltDadosXLS[j][2]) .and.;
                  (aAltDadosXLS[j][2])->(FieldPos(aAltDadosXLS[j][3])) > 0 
                  
                  WKEXCEL->(FieldPut(FieldPos(aAltDadosXLS[j][1]), (aAltDadosXLS[j][2])->(FieldGet(FieldPos(aAltDadosXLS[j][3])))))
               EndIf
            Next j
            //**
            
         MsUnlock("WKEXCEL")   
         SW8->(dbSkip())   
      EndDo       
   Next                                                     
      
   lOk := ShowDlgEmail(.T.,pProcesso)
   
   If lOk 
      If !FILE(alltrim(cDestXLS)+alltrim(cNomeXLS)+".xls") .Or.;
             ApMsgYesNo(StrTran(STR0004,"###",alltrim(cNomeXLS))) // "Deseja sobrescrever o arquivo ###.xls existente?"
         
         //Copia o Arquivo para o computador do usuário, gera o arquivo VbScript e cria a planilha
         If Cpy2Rmt() .And.;
            GeraVbs() .And.;
            DBF2XLS() 
            MsgInfo(StrTran(STR0005,"###",alltrim(cNomeXLS))) //"Arquivo ###.xls gerado com sucesso."
            If !Empty(cEmailDesp)
               If ApMsgYesNo(StrTran(STR0006,"###",alltrim(cEmailDesp))) //"Deseja enviar o arquivo gerado para o email: ### ?"
                  //Mensagem que irá para o email enviado ao despachante com a planilha
                  cBody := STR0007 + ENTER + ENTER //"Sr(a) Despachante:"
                  cBody += STR0008 + pProcesso + ENTER //"Anexo planilha com os dados referentes ao processo: "
                  cBody += STR0009 //"Após preencher, favor remeter para este email."
                  cBody += ENTER + ENTER
      
                  cBody += STR0010 //"Obs.: E-mail gerado automaticamente pelo SIGAEIC"
               
                  SendMail(cFrom,cEmailDesp,cEmailCC,cAssunto,cBody,cDestXLS,alltrim(cNomeXLS)+".xls")
               EndIf
            EndIf
         Else
            Alert(STR0011)//"Ocorreu algum erro no processo de exportação para XLS"
         EndIf
         //Apaga os arquivos temporários criados
         DelTemp(.T.)
      Else
      EndIf   
   Else
   EndIf 
   RestOrd(aOrd,.T.)         

   If Select("WKEXCEL") <> 0
      WKEXCEL->(E_EraseArq(cNomeFile))
   EndIf
                                             
Return                         

/*------------------------------------------------------------------------------------
Funcao      : DBF2XLS
Parametros  : 
Retorno     : 
Objetivos   : Verifica se existe o Excel instalado na máquina e executa o arquivo vbScript
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        :
*------------------------------------------------------------------------------------*/
Static Function DBF2XLS()
    
   If ! ApOleClient( 'MsExcel' )
      Return .F.
   Else 
      Processa({||WaitRun('cscript.exe "'+ cTempDbf +'nfe.vbs"')}, STR0012) //"Gerando Planilha XLS"  //RMD - 11/12/2012
   EndIf

Return .T.
                       
/*------------------------------------------------------------------------------------
Funcao      : Cpy2Rmt
Parametros  : 
Retorno     : 
Objetivos   : Copia o Arquivo DBF gerado para a pasta Remote do client
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        :
*------------------------------------------------------------------------------------*/
Static Function Cpy2Rmt()
   Local cOrigem := GetSrvProfString("STARTPATH","")+cNomeFile+".dbf"
   Local cDest := cTempDbf  //RMD - 11/12/2012
   Local lRet
   Local cNomeFileTemp:= cNomeFile
   
   //WFS 11/08/09
   If "CTREE" $ RealRDD()
      If IsSrvUnix()
         WKEXCEL->(DBCloseArea())
         lRet:= AvDtc2DbfUnix(cNomeFile,, cDest)
      Else
         cNomeFile:= AvDtc2DbfWin(, "WKEXCEL",, cDest)
         cNomeFile:= SubStr(cNomeFile, 1, At(".", cNomeFile)-1)
         WKEXCEL->(DBCloseArea())
         lRet:= .T.
      EndIf
   Else //---
      WKEXCEL->(dbCloseArea())
      lRet := CpyS2T(cOrigem,cDest,.F.)
   EndIf
   E_EraseArq(cNomeFileTemp)
   
Return lRet

/*------------------------------------------------------------------------------------
Funcao      : geraVbs
Parametros  : Valor lógico informando se a função está sendo chamada na exportação do processo para XLS
              Se for na exportação para XLS - .T.
              Se for na importação do XLS para o Protheus - .F.
Retorno     : 
Objetivos   : Gerar um arquivo vbScript com as informações necessárias para executar a macro
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :                                                 
Obs.        :
*------------------------------------------------------------------------------------*/
Static Function geraVbs(lExp)
   Local cVbs
   Local nHandler
   
   Default lExp := .T. 
   
   if lExp   
      cVbs := 'Dim xl' + ENTER
      cVbs += 'Dim xlw'+ ENTER 
      cVbs += 'Set xl = CreateObject("Excel.Application")'+ ENTER
      //Informa o diretório que se encontra a macro
      cVbs += 'Set xlw = xl.Workbooks.Open("'+cTempDbf+'NFE.xla")' + ENTER //Abrir o arquivo do Excel  //RMD - 11/12/2012
      //Informa o diretório que se encontra o arquivo DBF
      cVbs += 'xl.Run "NFE.xla!setPath","'+ cTempDbf+'"' + ENTER  //RMD - 11/12/2012
      //Informa o nome do DBF
      cVbs += 'xl.Run "NFE.xla!setDBF","'+alltrim(cNomeFile)+'"' + ENTER
      //Informa a pasta de onde será salva a planilha gerada
      cVbs += 'xl.Run "NFE.xla!setDest","'+alltrim(cDestXLS)+'"'+ ENTER
      //Informa o nome da planilha que serpa criada
      cVbs += 'xl.Run "NFE.xla!setFile","'+alltrim(cNomeXLS)+'"' + ENTER
      //Apresenta mensagem na tela 
      cVbs += 'Wscript.Echo "Gerando arquivo '+alltrim(cNomeXLS)+'.xls"' + ENTER
      //Executa a macro
      cVbs += 'xl.Run "NFE.xla!DBF2XLS"' + ENTER
      //Finaliza os objetos
      cVbs += 'xlw.Close False' + ENTER
      cVbs += 'xl.Quit' + ENTER  
      cVbs += 'xl.Destroy' + ENTER //WFS 13/08/09
      cVbs += 'Set xlw = Nothing ' + ENTER// Liberamos a memória
      cVbs += 'Set xl = Nothing' + ENTER    
   Else
      cVbs := 'Dim xl' + ENTER
      cVbs += 'Dim xlw'+ ENTER 
      cVbs += 'Set xl = CreateObject("Excel.Application")'+ ENTER
      cVbs += 'Set xlw = xl.Workbooks.Open("'+cTempDbf+'NFE.xla")' + ENTER //Abrir o arquivo do Excel      //RMD - 11/12/2012
      //Informa o caminho de onde se encotra o XLS
      cVbs += 'xl.Run "NFE.xla!setPath","'+ alltrim(cOrigPath)+'"' + ENTER
      //Informa o nome do XLS
      cVbs += 'xl.Run "NFE.xla!setFile","'+alltrim(cFile)+'"' + ENTER
      //Informa a estrutura do DBF que será criado com as informações do XLS,
      //a estrutrura é criada com base no SX3
      cVbs += 'xl.Run "NFE.xla!setEstru","'+StruSQL()+'"' + ENTER
      //Informa quais campos são numéricos, tendo em vista que não é possível
      //verificar através da macro diretamente
      cVbs += 'xl.Run "NFE.xla!setNumFields","'+cNumFields+'"' + ENTER      
      cVbs += 'Wscript.Echo "Gerando arquivo '+alltrim(cFile)+'.dbf"' + ENTER
      //Executa a macro
      cVbs += 'xl.Run "NFE.xla!XLS2DBF"' + ENTER
      //Finaliza os objetos
      cVbs += 'xlw.Close False' + ENTER  
      cVbs += 'xl.Quit' + ENTER  
      cVbs += 'xl.Destroy' + ENTER //WFS 13/08/09
      cVbs += 'Set xlw = Nothing ' + ENTER// Liberamos a memória
      cVbs += 'Set xl = Nothing' + ENTER    
   EndIF
    
   //Caso exista um arquivo antigo, exclui
   if File(cTempDbf+"nfe.vbs")  //RMD - 11/12/2012
      FErase(cTempDbf+"nfe.vbs")
   EndIf

   //Cria o arquivo vbScript
   nHandler := FCreate(cTempDbf+"nfe.vbs")  //RMD - 11/12/2012
   FWrite(nHandler, cVbs)
   FClose(nHandler)                                   
   
Return .T.              

/*------------------------------------------------------------------------------------
Funcao      : delTemp
Parametros  : lExp = Valor lógico informando se a função está sendo chamada na exportação do processo para XLS
              Se for na exportação para XLS - .T.
              Se for na importação do XLS para o Protheus - .F.
Retorno     : 
Objetivos   : Apagar os arquivos temporários criados
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        :
*------------------------------------------------------------------------------------*/
Static Function delTemp(lExp)
   default lExp := .F.   

   If File(cTempDbf+"nfe.vbs")  //RMD - 11/12/2012
      FErase(cTempDbf+"nfe.vbs")
   EndIf   

   If lExp
      IF File(cTempDbf+cNomeFile+".dbf")  //RMD - 11/12/2012
         FErase(cTempDbf+cNomeFile+".dbf")
      EndIf
   Else
      If File(cOriDBF)
         FErase(cOriDBF)
      EndIf
      If File(cDestDBF)
         FErase(cDestDBF)
      EndIf  
      If File(GetSrvProfString("STARTPATH","")+alltrim(cDbf)+".dbf")
         FErase(GetSrvProfString("STARTPATH","")+alltrim(cDbf)+".dbf")
      EndIf
   EndIf 
   //RMD - 11/12/2012
   If File(cTempDbf+"nfe.xla")
      FErase(cTempDbf+"nfe.xla")
   EndIf
   If File(cTempDbf+"nfe.xls")
      FErase(cTempDbf+"nfe.xls")
   EndIF
   If lIsDir(cTempDbf)
      DirRemove(cTempDbf)
   EndIf

Return         

/*------------------------------------------------------------------------------------
Funcao      : showDLGEmail
Parametros  : lExp - Valor lógico informando se a função está sendo chamada na exportação do processo para XLS
                     Se for na exportação para XLS - .T.
                     Se for na importação do XLS para o Protheus - .F.
              pProcesso - nº do Processo que está importando/exportando      
Retorno     : Valor lógico, .T. se as informações foram confirmadas ou .F. se o usuário cancelou a operação
Objetivos   : Obter dados para a criação do arquivo (Nome e caminho de onde será salvo) e para quais endereços será 
              enviado o email               
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        :
*------------------------------------------------------------------------------------*/
Static Function showDLGEmail(lExp,pProcesso)
   Local oDlg  
   Local lOpc //Valor lógico informando se as informações foram confirmadas ou se o usuário cancelou a operação                                                                        
   Local nCol := 10, nLinha := 10
   Local aOrd := SaveOrd({"SW6","SY5"})
   Local nLinhaFim := 340                                                             
   Local aUsuario //Armazena as informações do usuario logado
     
   // Sugere como email do Despachante, o email que consta no cadastro de despachante
   SW6->(dbSeek(xFilial("SW6")+AvKey(pProcesso,"B1_COD")))
   SY5->(dbSeek(xFilial("SY5")+AvKey(SW6->W6_DESP,"Y5_COD")))   
   cEmailDesp := SY5->Y5_EMAIL + space(100 - len(SY5->Y5_EMAIL)) //mantem o tamanho da MsGet de 100 caracteres
                 
   //Sugere como email do remetendo o endereço cadastrado do usuário logado
   //JVR - 08/09/09 - Posiciona o usuario para a busca de informações corretas.
   If PswSeek(__cUserId, .T.)
      aUsuario := PswRet(1)     
   EndIf 
   If Len(aUsuario) < 1 .Or. Len(aUsuario[1]) < 14 .Or. ValType(aUsuario[1][14]) <> "C"
      cFrom    := ""
   Else
      cFrom    := AllTrim(aUsuario[1][14]) + space(100 - len(AllTrim(aUsuario[1][14]))) //sugere o endereço de email cadastrado do usuário logado   
   EndIf                                
                                   
   //Sugere como assunto: Processo 'nome processo'
   cAssunto := STR0113 + pProcesso + space(50 - len(STR0113 + pProcesso))   
   
   If lExp
      nLinhaFim += 35
   EndIf
   
   DEFINE MSDIALOG oDlg TITLE STR0013 From 0,0 to nLinhaFim,500 PIXEL //"Parâmetros email"
      @ nLinha, nCol Say STR0014 of oDlg Pixel //"Nome do Arquivo"
      nLinha += 10
      if lExp
         @ nLinha, nCol MsGet cNomeXLS Size 230,10 Valid(valParam("NomeXLS")) of oDlg Pixel    
         nLinha += 15
         @ nLinha, nCol Say STR0015 of oDlg Pixel //"Diretório"
         nLinha += 10
         @ nLinha, nCol MsGet cDestXLS Size 200,10 Valid(valParam("DestXLS")) of oDlg Pixel                                                                     
         nLinha += 15                          
      Else
         @ nLinha, nCol MsGet cFile Size 230,10  when .F. of oDlg Pixel    
         nLinha += 15
      EndIF
      
      @ nLinha, nCol Say STR0114 of oDlg Pixel //"De"
      nLinha += 10
      @ nLinha, nCol MsGet cFrom Size 230,10 Valid(valParam("From")) of oDlg Pixel     
      nLinha += 15                                                  
      
      @ nLinha, nCol Say STR0016 of oDlg Pixel //"Email Despachante"
      nLinha += 10
      @ nLinha, nCol MsGet cEmailDesp Size 230,10 Valid(valParam("EmailDesp")) of oDlg Pixel     
      nLinha += 15                                                  
      @ nLinha, nCol Say "CC" of oDlg Pixel
      nLinha += 10
      @ nLinha, nCol MsGet cEmailCC Size 230,10 Valid(valParam("EmailCC")) of oDlg Pixel    
      nLinha += 15                                                  
      @ nLinha, nCol Say STR0017 of oDlg Pixel //"Assunto"
      nLinha += 10
      @ nLinha, nCol MsGet cAssunto Size 230,10 of oDlg Pixel 
      nLinha += 20                                                                                                                        
      @ nLinha, nCol+123 Button STR0018 Size 50,15 Action(lOpc := .T., oDlg:End()) of oDlg Pixel // OK
      @ nLinha, nCol+178 Button STR0019 Size 50,15 Action(lOpc := .F., oDlg:End()) of oDlg Pixel // "Cancelar"
    
      If lExp
         Define SBUTTON From 45, 212 Type 14 Action(selDir()) enable of oDlg Pixel      
      EndIf   

   ACTIVATE MSDIALOG oDlg Centered
                 
   If lExp
      cNomeXLS := AltCaracter(cNomeXLS)
   EndIf   
   
   RestOrd(aOrd,.T.)

Return lOpc                                             

/*------------------------------------------------------------------------------------
Funcao      : ValParam
Parametros  : Campo para validação
Retorno     : Valor lógico - .T. a informação do campo é válida, .F. a informação não é válida
Objetivos   : Validar as informações da Dialog da função showDLGEmail
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        :
*------------------------------------------------------------------------------------*/
Static Function ValParam(cCampo)
   Local lRet := .T.
   Local aDir                   		
   Local cTempXLS                                                
   
   If cCampo == "NomeXLS"
      If Len(alltrim(cNomeXLS)) < 3
         Alert(STR0020) //"Insira um nome de arquivo válido."
         lRet := .F.
      EndIf   
   ElseIf cCampo == "DestXLS"
      If RAT("\",cDestXLS) == len(alltrim(cDestXLS))
         cTempXLS := subStr(cDestXLS,1,len(alltrim(cDestXLS))-1)
      Else
         cTempXLS := cDestXLS
      EndIf     
      aDir := Directory(cTempXLS,"D")
      //if len(aDir) == 0 WFS 13/08/09
      If (Len(aDir) == 0 .Or. !lIsDir(cTempXLS)) .And. Upper(AllTrim(cTempXLS)) <> GetTempPath()
         
         Alert(STR0021) //"Insira um diretório de destino válido."
         lRet := .F.
      
      EndIf          	
   ElseIf cCampo == "EmailDesp"
      If At("@",cEmailDesp) <= 1 .Or. At(".",cEmailDesp) <= 3
         Alert(STR0022)//"Insira um email válido."
         lRet := .F.
      EndIf                   
   ElseIf cCampo == "From"
      If At("@",cFrom) <= 1 .Or. At(".",cFrom) <= 3
         Alert(STR0022)//"Insira um email válido."
         lRet := .F.
      EndIf                         
   ElseIf cCampo == "EmailCC"
      If !Empty(cEmailCC) .And. (At("@",cEmailCC) <= 1 .Or. At(".",cEmailCC) <= 3)
         Alert(STR0022) //"Insira um email válido."
         lRet := .F.
      EndIf  
   EndIf
    
Return lRet                     
       

/*------------------------------------------------------------------------------------
Funcao      : selDir 
Parametros  : 
Retorno     : 
Objetivos   : Apresentar uma Dialog para o usuário selecionar o diretório desejado
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        :
*------------------------------------------------------------------------------------*/
Static Function selDir()
   Local cTitle:= STR0023//"Selecione o Diretório"
   Local cMask := ""//"Arquivo Excel|*.xls"
   Local nDefaultMask //:= 0
   Local cDefaultDir  := GetTempPath()
   Local nOptions:= GETF_OVERWRITEPROMPT+GETF_LOCALHARD+GETF_NETWORKDRIVE+GETF_RETDIRECTORY
   Local cPath                   
                  
   cPath := cGetFile(cMask,cTitle,nDefaultMask,cDefaultDir,,nOptions)

   If Empty(cPath)
      Return cDestXLS
   Else
      cDestXLS := cPath + space(len(cDestXLS) - len(cPath)) // mantem o tamanho da msGet de 150 caracteres 
   EndIf
Return 


/*------------------------------------------------------------------------------------
Funcao      : CriaEstru
Parametros  : pOpc - Caracter 
                E - estrutura para a work WKEXCEL (Exportação para XLS)
                I - estrutura para a work WKDADOSXLS (Importação dos dados da XLS)
                ERRO - estrutura para a work WKERRO  (Importação dos dados da XLS)                          
Retorno     : vetor com a estrutura solicitada
Objetivos   : Fornecer a estrutura para criação das works
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        : Versão beta, alguns campos não estão sendo exportados para a planilha
*------------------------------------------------------------------------------------*/
Static Function CriaEstru(pOpc)
   Local nTamanho
   Private aEstru := {}
   
   If pOpc == "E" .Or. pOpc == "I"
      aAdd(aEstru,{"WK_HAWB"      ,AVSX3("W8_HAWB"   ,AV_TIPO), AVSX3("W8_HAWB"   ,AV_TAMANHO),0                             }) //	Processo
      //aAdd(aEstru,{"WK_DESC_I" ,AVSX3("B1_DESC"   ,AV_TIPO), AVSX3("B1_DESC"   ,AV_TAMANHO),0                             }) // Descrição do item

      Do Case 
      Case cMV_DESC == "0"
         aAdd(aEstru,{"WK_DESC_I" ,AVSX3("B1_DESC"  ,AV_TIPO), AVSX3("B1_DESC"   ,AV_TAMANHO),0                             }) // Descrição do item
      Case cMV_DESC == "1" 
         aAdd(aEstru,{"WK_DESC_I" ,AVSX3("B1_DESC"  ,AV_TIPO), 220,0                             }) // Descrição do item
      Case cMV_DESC == "2" 
         aAdd(aEstru,{"WK_DESC_I" ,AVSX3("B1_DESC"  ,AV_TIPO), 220,0                             }) // Descrição do item
      Case cMV_DESC == "3"            
         aAdd(aEstru,{"WK_DESC_I" ,AVSX3("B1_DESC"  ,AV_TIPO), 220,0                             }) // Descrição do item        
      EndCase
         
      aAdd(aEstru,{"WK_COD_I"  ,AVSX3("B1_COD"    ,AV_TIPO),AVSX3("B1_COD"    ,AV_TAMANHO),0                             }) // Código do Item - CCH - 09/09/09
      aAdd(aEstru,{"WK_NCM"    ,AVSX3("W8_TEC"    ,AV_TIPO),AVSX3("W8_TEC"    ,AV_TAMANHO),0                             }) // NCM
      aAdd(aEstru,{"WK_EX_NCM" ,AVSX3("W8_EX_NCM" ,AV_TIPO),AVSX3("W8_EX_NCM" ,AV_TAMANHO),0                             }) // EX_NCM
      aAdd(aEstru,{"WK_EX_NBM" ,AVSX3("W8_EX_NBM" ,AV_TIPO),AVSX3("W8_EX_NBM" ,AV_TAMANHO),0                             }) // EX_NBM
      aAdd(aEstru,{"WK_FABR"   ,AVSX3("A2_NOME"   ,AV_TIPO),AVSX3("A2_NOME"   ,AV_TAMANHO),0                             }) // Fabricante
      aAdd(aEstru,{"WK_INVOICE",AVSX3("W8_INVOICE",AV_TIPO),AVSX3("W8_INVOICE",AV_TAMANHO),0                             }) // Invoice
      aAdd(aEstru,{"WK_CODFORN",AVSX3("W8_FORN"   ,AV_TIPO),AVSX3("W8_FORN"   ,AV_TAMANHO),0                             }) // Código Fornecedor
      IF EICLOJA()
         aAdd(aEstru,{"WK_LOJFORN",AVSX3("W8_FORLOJ"   ,AV_TIPO),AVSX3("W8_FORLOJ"   ,AV_TAMANHO),0                             }) //Loja Fornecedor
      ENDIF
      aAdd(aEstru,{"WK_FORN"   ,AVSX3("A2_NOME"   ,AV_TIPO),AVSX3("A2_NOME"   ,AV_TAMANHO),0                             }) // Nome Fornecedor
      aAdd(aEstru,{"WK_MOEDA"  ,AVSX3("W9_MOE_FOB",AV_TIPO),AVSX3("W9_MOE_FOB"  ,AV_TAMANHO),0                             }) // Moeda
      nTamanho := AVSX3("W8_UNID"   ,AV_TAMANHO) + AVSX3("AH_UMRES"   ,AV_TAMANHO) + 1// +1 para adicionar o caracter "-" separando os campos
      aAdd(aEstru,{"WK_UNID"   ,"C"                        ,CorrigeTam(nTamanho)                      ,0                             }) // Unidade de medida
      aAdd(aEstru,{"WK_QTDE"   ,AVSX3("W8_QTDE"   ,AV_TIPO),AVSX3("W8_QTDE"   ,AV_TAMANHO),AVSX3("W8_QTDE" ,AV_DECIMAL)  }) // Quantidade
      aAdd(aEstru,{"WK_PRECO"  ,AVSX3("W8_PRECO"  ,AV_TIPO),AVSX3("W8_PRECO"  ,AV_TAMANHO),AVSX3("W8_PRECO",AV_DECIMAL)  }) // Preço
      aAdd(aEstru,{"WK_PEDIDO" ,AVSX3("W8_PO_NUM" ,AV_TIPO),AVSX3("W8_PO_NUM" ,AV_TAMANHO),0                             }) // Pedido
      aAdd(aEstru,{"WK_POSICAO",AVSX3("W8_POSICAO",AV_TIPO),AVSX3("W8_POSICAO",AV_TAMANHO),0                             }) // Posição  
      aAdd(aEstru,{"WK_PGI_NUM",AVSX3("W8_PGI_NUM",AV_TIPO),AVSX3("W8_PGI_NUM",AV_TAMANHO),0                             }) // Número da PLI  
      aAdd(aEstru,{"WK_INCOTER",AVSX3("W9_INCOTER",AV_TIPO),AVSX3("W9_INCOTER",AV_TAMANHO),0                             }) // Incoterm  
      aAdd(aEstru,{"WK_ADICAO" ,AVSX3("W8_ADICAO" ,AV_TIPO),AVSX3("W8_ADICAO" ,AV_TAMANHO),0                             }) // Adição  
      aAdd(aEstru,{"WK_SEQ_ADI",AVSX3("W8_SEQ_ADI",AV_TIPO),AVSX3("W8_SEQ_ADI",AV_TAMANHO),0                             }) // Sequencia do item na adição  
   
      If pOpc == "I"
         aAdd(aEstru,{"WK_ERRO","C",50,0}) 
      EndIf
   
   ElseIf pOpc == "ERRO"
      aAdd(aEstru,{"WK_LINHA" ,"N",4,0})
      aAdd(aEstru,{"WK_SEQ"   ,"N",2,0})
      aAdd(aEstru,{"WK_MOTIVO","C",100,0})
      aAdd(aEstru,{"WK_ALERTA","L",1,0})
   EndIf
   
   //Ponto de entrada para alterar a estrutura da Work
   If EasyEntryPoint("NFEEXCEL")
      ExecBlock("NFEEXCEL",.F.,.F.,"SET_ESTRUTURA")
   EndIf
   
return aEstru


/*------------------------------------------------------------------------------------
Funcao      : SendMail
Parametros  : pFrom      - Endereço de email do remetente 
              pEmailDesp - Endereço de email do despachante
              pEmailCC   - Endereço de email para enviar cópia do email
              pAssunto   - Assunto do email
              pBody      - Mensagem do email
              pPath      - Caminho de onde se encontra o arquivo que será anexado
              pFile      - Nome do arquivo que será anexado
Retorno     : 
Objetivos   : Enviar email ao despachante com a planilha criada em anexo
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        :
*------------------------------------------------------------------------------------*/
Static Function SendMail(pFrom,pEmailDesp,pEmailCC,pAssunto,pBody,pPath,pFile)

   Local lAutentica  := EasyGParam("MV_RELAUTH",,.F.) 
   Local lOk       
   Local cOrigem
   Local cDestino

   Local cErrorMsg := ""

   Local cFrom, cTo, cCC, cAttachment, cBody, cSubject

   cServer   := EasyGParam("MV_RELSERV")
   cAccount  := EasyGParam("MV_RELACNT") //Usado na autenticação no servidor 
   cPassword := EasyGParam("MV_RELAPSW") //Usado na autenticação no servidor        
   cFrom     := alltrim(pFrom)
   cTo       := alltrim(pEmailDesp)
   cCC       := alltrim(pEmailCC)
   cSubject  := alltrim(pAssunto)
   
   //Corpo do e-mail
   cBody := pBody
   
   If(Empty(cFrom) .Or. Empty(cTo))
      Alert(STR0115) //Remetente ou destinatário em branco, não será possível o envio do email.
      Return .F.
   EndIf
      
   //Copia o arquivo que será anexado para o servidor
   cOrigem  := alltrim(pPath)+alltrim(pFile)
   cDestino := GetSrvProfString("STARTPATH","")
   If CpyT2S(cOrigem,cDestino,.F.) == .F.
      Alert(STR0024) //"Erro ao copiar o anexo para o servidor."
      Return .F.
   EndIf
   
   //Anexo
   cAttachment := cDestino + alltrim(pFile)    
   
   //Conecta no servido de e-mails
   CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword RESULT lOK
   
   If !lOK
      Alert(STR0025,STR0026) // "Falha na Conexão com Servidor de E-Mail","ERRO"               
      Return .F.
   EndIf
   
   //Faz autenticação
   If lAutentica
      If !MailAuth(cAccount,cPassword)
         Alert(STR0027,STR0026) //"Falha na Autenticacao do Usuário","ERRO"
         DISCONNECT SMTP SERVER RESULT lOk
         
         IF !lOk
            GET MAIL ERROR cErrorMsg
            Alert(STR0028+cErrorMsg,STR0026) //"Erro na Desconexao: "cErrorMsg, "ERRO"
            Return .F.
         EndIf
	  EndIf
   EndIf
   
   //Envia  
   IF !EMPTY(cCC)
      SEND MAIL FROM cFrom TO cTo CC cCC SUBJECT cSubject BODY cBody ATTACHMENT cAttachment RESULT lOK
   Else
      SEND MAIL FROM cFrom TO cTo SUBJECT cSubject BODY cBody ATTACHMENT cAttachment RESULT lOK
   EndIf
   
   If !lOK      
      Alert(STR0029)//"Falha no Envio de E-Mail"
   Else
      MsgInfo(STR0030) // "Email enviado com sucesso."
   EndIf
    
   FErase(cAttachment)                          
      
   DISCONNECT SMTP SERVER
Return                                                       

/*------------------------------------------------------------------------------------
Funcao      : ImpProcXLS
Parametros  : 
Retorno     : 
Objetivos   : Importar dados de um XLS, validar os dados e gravar na base de dados
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        : Versão beta, alguns campos não existem na planilha
*------------------------------------------------------------------------------------*/
Function ImpProcXLS()
   Local cSubStr //Armazena substrings com apenas o código de campos chaves
   Local nICMS   //Armazena o valor do ICMS da base de dados
   Local nTamCampo //Armazena o tamanho de campos na base de dados
   Local oDLG                                
   Local nLinha //Chave usada na WKERRO, usado para identificar qual item da MsSelect pertence o erro
   Local nSeq   //Sequencial do erro para cada item na WKERRO
   Local aCores := {{ "Empty(WKDADOSXLS->WK_ERRO)" , "BR_VERDE" } , { "!Empty(WKDADOSXLS->WK_ERRO)" , "BR_VERMELHO" } }  //Condição para a marcação da MsSelect
   Local lErro  := .F.  //Flag para marcar se existem erros ou alerta, caso seja somente alerta, a integração pode continuar normalmente   
   Local lErroAdi := .F. //Flag para verificar se existem erros na adição
   Local lIntegra := .F.  
   Local bOk := {|| lIntegra := .T.,oDlg:End()}
   Local bCancel := {|| oDlg:End()}
   Local lOk := .F.

   Local aOrdSW9:= {}                                                                                                                             
   
   Local cBody // Corpo da mensagem que será enviada por parametro para o função responsável pelo envio do email
   
   Local cFileWork //Armazena o arquivo da WKDADOSXLS      
   Local cFileErro //Armazena o arquivo da WKERRO
   Local aButtons := {{"DBG09",{||Legenda("ITENS")},STR0106,STR0106}} //Botão Legenda na EnChoice - "Legenda"
   Local cLoja := ""
   //JVR - 03/02/2010 - utilizado no ponto de entrada
   Local i
   Private aAltDadosXLS := {}
   
   Private oSelect                 
   Private aCampos //Vetor com os campos para a MsSelect                                                                              
   Private aEstru    //Estrutura da work WKDADOSXLS   
   Private aEstrErro //Estrutura da work WKERRO
   
   Private cOriDBF := "" //Armazena a origem do DBF temporário
   Private cDestDBF := ""//Armazena a origem do DBF temporário
  
   //Variáveis usadas para a integração com o EXCEL
   Private cOrigPath := GetTempPath()+space(150-Len(GetTempPath())) //tamanho total 150 caracteres - caminho de onde se encontra o arquivo       
   Private cFile //Nome do XLS que será importado  
   Private cDBF  //Nome do arquivo DBF gerado, devido a restrição do DBF, o tamanho máximo é de 8 caracteres
   Private cNumFields := "" //Informa para a planilha do EXCEL, quais campos são numéricos          
   Private cMV_DESC := If(ValType(EasyGParam("MV_AVG0194",,"0")) == "N", AllTrim(Str(EasyGParam("MV_AVG0194",,"0"))), EasyGParam("MV_AVG0194",,"0"))  //RMD - 11/12/2012
   //Variáveis para o envio do email, valores alterados pela função showDlgEmail
   Private cDestXLS
   Private cNomeXLS
   Private cEmailDesp 
   Private cEmailCC   := space(100)
   Private cAssunto   := STR0050 + space(12)  //"PROCESSO"
   Private cTempDbf := GetTempPath() + CriaTrab(,.F.) + "\"  //RMD - 11/12/2012
      
   //Verifica se existe a macro no remote
   If !ExistFile()
      return .F.
   EndIf
   
   //Apresenta a tela de seleção do arquivo
   lOk := showDLGImp()                               
                           
   If lOk
      //Gera o vbsScript
      GeraVbs(.F.)  
      
      //Corrige o nome do arquivo DBF para o tamanho máximo de 8 caracteres
      //if len(cDBF) > 8         // Nopado por GFP - 11/12/2012                                 
      //   cDBF = subStr(cDBF,1,8)
      //EndIf
         
      If File(cOrigPath+cDBF+".dbf")
         FErase(cOrigPath+cDBF+".dbf")
      EndIF
      
      If File(cOrigPath+SubStr(cDBF,1,8)+".dbf")    //GFP - 11/12/2012 
         FErase(cOrigPath+SubStr(cDBF,1,8)+".dbf")
      EndIF
      
      //Executa a macro
      Processa({||WaitRun('cscript.exe "'+cTempDbf+'nfe.vbs"')},STR0031) //"Importando dados"  //RMD - 11/12/2012
     
      If Select("WKDADOSXLS") > 0 
         WKDADOSXLS->(DbCloseArea())
      EndIf
      aEstru := CriaEstru("I")               
      cFileWork := E_CriaTrab(,aEstru,"WKDADOSXLS")

      If Select("WKERRO") > 0 
         WKDADOSXLS->(DbCloseArea())
      EndIf
      aEstrErro := CriaEstru("ERRO")    
      cFileErro := E_CriaTrab(,aEstrErro,"WKERRO")
      
      If !File(Alltrim(cOrigPath)+Alltrim(cDBF)+".dbf")   //GFP - 11/12/2012 
         If File(Alltrim(cOrigPath)+Alltrim(Left(cDBF, 8))+".dbf")
         	cDBF := Alltrim(Left(cDBF, 8))
         EndIf
      EndIf
                       
      //Copia o arquivo para o servidor
      cOriDBF  := alltrim(cOrigPath)+alltrim(cDBF)+".dbf"    
      cDestDBF := GetSrvProfString("STARTPATH","")
      If CpyT2S(cOriDBF,cDestDBF,.T.) == .F.
         Alert(STR0032) //"Erro ao copiar o arquivo temporário para o servidor."
         WKDADOSXLS->(E_EraseArq(cFileWork))
         WKERRO->(E_EraseArq(cFileErro))
         DelTemp()
         Return .F.
      EndIf
      
      //Abre o arquivo gerado pela macro
      dbUseArea(.T.,"DBFCDXADS",cDBF,"DBFXLS") 	                	
      
      
      SX3->(dbSetOrder(2))
      SW8->(dbSetOrder(6))
      SYP->(dbSetOrder(1))                        
      SYJ->(dbSetOrder(1))                        
      EIJ->(dbSetOrder(1))
      SY8->(dbSetOrder(1))
      SJR->(dbSetOrder(1))
      SJC->(dbSetOrder(1))
      SW9->(dbSetOrder(1))                          
      SW6->(dbSetOrder(1))
                        

      If ExisteNF(DBFXLS->WK_HAWB)
         Alert(StrTran(STR0001,"###",alltrim(DBFXLS->WK_HAWB))) // "O processo "+alltrim(DBFXLS->WK_HAWB)+" já existe Nota Fiscal")
         return .F.   
      EndIf
      
      //Realiza a validação dos dados
      //A work WKERRO, armazena a posição do item na msSelect e o erro encontrado
      //Verifica se existem erros na adição e sequencia de adição
      lErroAdi := VerifSeq()

      DBFXLS->(dbGoTop())
      
      While DBFXLS->(!EOF())
         SW8->(dbSeek(xFilial("SW8")+AvKey(DBFXLS->WK_HAWB,"W8_HAWB")+AvKey(DBFXLS->WK_INVOICE,"W8_INVOICE")+AvKey(DBFXLS->WK_PEDIDO,"W8_PO_NUM")+;
                                     AvKey(DBFXLS->WK_POSICAO,"W8_POSICAO")+AvKey(DBFXLS->WK_PGI_NUM,"W8_PGI_NUM")))
            
         nSeq := 1
         
         RecLock("WKDADOSXLS",.T.)
         
         nLinha := WKDADOSXLS->(Recno())
         
         //Dados não editáveis na planilha
         WKDADOSXLS->WK_HAWB := DBFXLS->WK_HAWB
         WKDADOSXLS->WK_DESC_I := DBFXLS->WK_DESC_I     
         WKDADOSXLS->WK_COD_I  := DBFXLS->WK_COD_I // Código do Item - CCH - 09/09/09
         WKDADOSXLS->WK_NCM := DBFXLS->WK_NCM
         WKDADOSXLS->WK_EX_NCM := DBFXLS->WK_EX_NCM
         WKDADOSXLS->WK_EX_NBM := DBFXLS->WK_EX_NBM   
         WKDADOSXLS->WK_FABR := DBFXLS->WK_FABR
         WKDADOSXLS->WK_INVOICE := DBFXLS->WK_INVOICE
         WKDADOSXLS->WK_CODFORN := DBFXLS->WK_CODFORN
         IF EICLOJA()
            WKDADOSXLS->WK_LOJFORN := DBFXLS->WK_LOJFORN
         ENDIF
         WKDADOSXLS->WK_FORN := DBFXLS->WK_FORN
         WKDADOSXLS->WK_MOEDA := DBFXLS->WK_MOEDA
         WKDADOSXLS->WK_UNID := DBFXLS->WK_UNID
         WKDADOSXLS->WK_QTDE := DBFXLS->WK_QTDE  
         WKDADOSXLS->WK_PRECO := DBFXLS->WK_PRECO              
         WKDADOSXLS->WK_PEDIDO := DBFXLS->WK_PEDIDO 
         WKDADOSXLS->WK_POSICAO := DBFXLS->WK_POSICAO
         WKDADOSXLS->WK_PGI_NUM := DBFXLS->WK_PGI_NUM


         //Ponto de entrada para retornar os dados da work do excel (DBFXLS) para a work que será usada na importação na base de dados (WKDADOSXLS)
         If EasyEntryPoint("NFEEXCEL")
            ExecBlock("NFEEXCEL",.F.,.F.,"IMPDADOS_WORK")
         EndIf

         //JVR - 03/02/10
         aAltDadosXLS := {}
         If(EasyEntryPoint("NFEEXCEL"),Execblock("NFEEXCEL",.F.,.F.,"DADOSXLS"),)//JVR - 02/02/2010 - Permite alterar o conteudo da Work.
         For i:=1 to Len(aAltDadosXLS)
            If WKEXCEL->(FieldPos(aAltDadosXLS[i][1])) > 0 .and. chkfile(aAltDadosXLS[i][2]) .and.;
                  (aAltDadosXLS[i][2])->(FieldPos(aAltDadosXLS[i][3])) > 0
                  
               WKEXCEL->(FieldPut(FieldPos(aAltDadosXLS[i][1]), (aAltDadosXLS[i][2])->(FieldGet(FieldPos(aAltDadosXLS[i][3])))))
            EndIf
         Next i
         //**

         IF EICLOJA() .And. Empty(cLoja := DBFXLS->WK_LOJFORN)
         
            aOrdSW9:= SaveOrd({"SW9"})
            
            SW9->(DbSetOrder(1))
            
            IF SW9->(dbSeek(xFilial("SW9")+AvKey(DBFXLS->WK_INVOICE,"W9_INVOICE")+AvKey(DBFXLS->WK_CODFORN,"W9_FORN")))
              
               DO WHILE SW9->(!EOF()) .AND. xFilial("SW9") == SW9->W9_FILIAL .AND. DBFXLS->WK_INVOICE == SW9->W9_INVOICE .AND. DBFXLS->WK_CODFORN == SW9->W9_FORN
         
                  IF SW9->W9_HAWB == DBFXLS->WK_HAWB
                     cLoja:= SW9->W9_FORLOJ
                     EXIT
                  ENDIF
               
                  SW9->(DbSkip())
               ENDDO
         
            ENDIF
         
            RestOrd(aOrdSW9,.T.)
            
            //SA2->(DbSetOrder(1))
            //IF SA2->(DbSeek(xFilial("SA2")+ AvKey(DBFXLS->WK_CODFORN,"W9_FORN")))
            //   cLoja:= SA2->A2_LOJA
            //ENDIF
         
         ENDIF

         
         If !Empty(DBFXLS->WK_INCOTER)
            //TDF 06/12/2010 - ACRESCENTA O HAWB NA CHAVE DE BUSCA  
            SW9->(dbSeek(xFilial("SW9")+AvKey(DBFXLS->WK_INVOICE,"W9_INVOICE")+AvKey(DBFXLS->WK_CODFORN,"W9_FORN")+IF(EICLOJA(),cLoja,"")+AvKey(DBFXLS->WK_HAWB,"W9_HAWB")))
            //Verifica se está diferente na base
            If Alltrim(SW9->W9_INCOTER) <> alltrim(DBFXLS->WK_INCOTER)
               //Verifica se é um Incoterm válido
               If !SYJ->(dbSeek(xFilial("SYJ")+AvKey(DBFXLS->WK_INCOTER,"YJ_COD")))   
                  WKERRO->(dbAppend())
                  WKERRO->WK_LINHA := nLinha 
                  WKERRO->WK_SEQ   := nSeq 
                  WKERRO->WK_MOTIVO  := STR0033+DBFXLS->WK_INCOTER //"Incoterm Incorreto: "
                  WKERRO->WK_ALERTA  := .F.
                  WKDADOSXLS->WK_ERRO := STR0034 //"Clique para visualizar os erros"
                  lErro := .T.
                  nSeq++            
               Else //Diferente da base
                  WKERRO->(dbAppend())
                  WKERRO->WK_LINHA := nLinha 
                  WKERRO->WK_SEQ   := nSeq 
                  WKERRO->WK_MOTIVO  := STR0035+DBFXLS->WK_INCOTER //"Incoterm informado diferente da Invoice: "
                  WKERRO->WK_ALERTA  := .T.
                  WKDADOSXLS->WK_ERRO := STR0034 //"Clique para visualizar os erros"
                  nSeq++
               EndIf   
            EndIf     
            WKDADOSXLS->WK_INCOTER := DBFXLS->WK_INCOTER
         EndIf
          
         If lErroAdi 
            WKERRO->(dbAppend())
            WKERRO->WK_LINHA := nLinha 
            WKERRO->WK_SEQ   := nSeq 
            WKERRO->WK_MOTIVO  := STR0049 //"Existem erros na Adição, não obedece uma ordem."
            WKERRO->WK_ALERTA  := .F.
            WKDADOSXLS->WK_ERRO := STR0034 //"Clique para visualizar os erros"
            lErro := .T.
         EndIf
                  
         If !Empty(DBFXLS->WK_ADICAO)
            SX3->(dbSeek("W8_ADICAO"))
            nTamCampo := SX3->X3_TAMANHO             
            cSubStr := alltrim(DBFXLS->WK_ADICAO)
            cSubStr := acertaChave(cSubStr,nTamCampo,.T.)            
            WKDADOSXLS->WK_ADICAO := cSubStr
         EndIf
         
         If !Empty(DBFXLS->WK_SEQ_ADI)
            SX3->(dbSeek("W8_SEQ_ADI"))
            nTamCampo := SX3->X3_TAMANHO             
            cSubStr := alltrim(DBFXLS->WK_SEQ_ADI)
            cSubStr := acertaChave(cSubStr,nTamCampo,.T.)            
            WKDADOSXLS->WK_SEQ_ADI := cSubStr
         EndIf                         
                  
         MsUnlock("WKDADOSXLS")
         DBFXLS->(dbSkip())
      EndDo
                 
      aCampos :={{"WK_HAWB"    ,"",STR0050,"" },;
                 {"WK_DESC_I"  ,"",STR0051,"" },;
                 {"WK_COD_I"   ,"",STR0116,"" },; // Código do Item - CCH - 09/09/09
                 {"WK_NCM"     ,"",STR0052,"" },;
                 {"WK_EX_NCM"  ,"",STR0053,"" },;
                 {"WK_EX_NBM"  ,"",STR0054,"" },;
                 {"WK_FABR"    ,"",STR0055,"" },;
                 {"WK_INVOICE" ,"",STR0056,"" },;   
                 {"WK_FORN"    ,"",STR0057,"" },;   
                 {"WK_MOEDA"   ,"",STR0069,"" },;                    
                 {"WK_UNID"    ,"",STR0058,"" },;   
                 {"WK_QTDE"    ,"",STR0059,"" },;   
                 {"WK_PRECO"   ,"",STR0060,"" },;   
                 {"WK_PEDIDO"  ,"",STR0061,"" },; 
                 {"WK_POSICAO" ,"",STR0062,"" },;   
                 {"WK_PGI_NUM" ,"",STR0063,"" },;   
                 {"WK_INCOTER" ,"",STR0065,"" },;                                     
                 {"WK_ADICAO"  ,"",STR0080,"" },;
                 {"WK_SEQ_ADI" ,"",STR0081,"" },;
                 {"WK_ERRO "   ,"",STR0082,"" }} 

      WKDADOSXLS->(dbGoTop())

      //Ponto de entrada para personalizar a estrutura da tela de retorno (aCampos)
      If EasyEntryPoint("NFEEXCEL")
         ExecBlock("NFEEXCEL",.F.,.F.,"TELA_RETORNO")
      EndIf
      
      aPos := {}
     
      DEFINE MSDIALOG oDlg TITLE STR0083 FROM DLG_LIN_INI,DLG_COL_INI TO DLG_LIN_FIM-15,DLG_COL_FIM-15 Pixel //"Dados obtidos XLS"
         aPos := PosDlg(oDlg)    
         If SetMDIChild()
            aPos[3] -= 5
         EndIf 

         oSelect :=MsSelect():New("WKDADOSXLS",,,aCampos,@lInverte,@cMarca,aPos,,,,,aCores)      
         //Apresenta os erros encontrados no item selecionado
         oSelect:oBrowse:Align :=  CONTROL_ALIGN_ALLCLIENT //wfs
         oSelect:bAval := {|| ShowErrors()}
      Activate MSDIALOG oDlg on Init EnchoiceBar(oDlg,bOk,bCancel,,aButtons) CENTERED 
      
      If lIntegra
         If !lErro
            If ApMsgYesNo(STR0084) //"Deseja atualizar a base de dados com os dados da planilha?"    
               Processa({|| AtuDados()},STR0085) //"Atualizando Base de Dados"  
            EndIf               
         Else
            If ApMsgYesNo(STR0086) //"Existem erros na planilha, deseja enviar um email com a planilha comunicando os erros ao despachante?"
               showDLGEmail(.F.,WKDADOSXLS->WK_HAWB)                        
               cBody := MontaMSG()
               SendMail(cFrom,cEmailDesp,cEmailCC,cAssunto,cBody,cOrigPath,cFile)         
            EndIf            
         EndIf
      EndIf

      DBFXLS->(dbCloseArea())
      WKDADOSXLS->(E_EraseArq(cFileWork))
      WKERRO->(E_EraseArq(cFileErro))
      DelTemp()
        
   EndIf
Return                                                   

/*------------------------------------------------------------------------------------
Funcao      : showDLGImp
Parametros  : 
Retorno     : 
Objetivos   : Apresentar Dialog para o usuário informar o XLS que deseja importar
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        :
*------------------------------------------------------------------------------------*/
Static Function showDLGImp()
   Local nCol   := 10
   Local nLinha := 10                                   
   Local oDlg                          
   Local lRet := .F.
   Local bOk := {|| lRet := .T.,oDlg:End()}    
                                                          
   DEFINE MSDIALOG oDlg TITLE STR0087 From 0,0 to 150,500 PIXEL //"Importação de processos"
      @ nLinha, nCol Say STR0088 of oDlg Pixel //"Caminho do XLS"
      nLinha += 10
      @ nLinha, nCol MsGet cOrigPath  Size 200,10 Valid() of oDlg Pixel                                                                                     
      nLinha += 20                                                                                                                        
      @ nLinha, nCol+123 Button STR0018 Size 50,15 Action(if(valFile(),eval(bOk),)) of oDlg Pixel //"OK"
      @ nLinha, nCol+178 Button STR0019 Size 50,15 Action(lRet := .F., oDlg:End()) of oDlg Pixel //"Cancelar"

      Define SBUTTON From 20, 212 Type 14 Action(selXLS()) enable of oDlg Pixel     
      
   ACTIVATE MSDIALOG oDlg Centered
    
return lRet

/*------------------------------------------------------------------------------------
Funcao      : selXLS
Parametros  : 
Retorno     : 
Objetivos   : Apresentar Dialog para o usuário selecionar o arquivo XLS
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        :
*------------------------------------------------------------------------------------*/
Static Function selXLS()
   Local cTitle:= STR0089//"Selecione o processo"
   Local cMask := STR0090+"|*.xls" //"Arquivo Excel
   Local nDefaultMask //:= 0
   Local cDefaultDir  := GetTempPath()
   Local nOptions:= GETF_OVERWRITEPROMPT+GETF_LOCALHARD+GETF_NETWORKDRIVE
   Local cOrig                   
                  
   cOrig := cGetFile(cMask,cTitle,nDefaultMask,cDefaultDir,,nOptions)

   If Empty(cOrig)
      Return cOrigPath
   Else
      cOrigPath := cOrig + space(len(cOrigPath) - len(cOrig)) // mantem o tamanho da msGet de 150 caracteres 
   EndIf
Return 


/*------------------------------------------------------------------------------------
Funcao      : valFile
Parametros  : 
Retorno     : Valor lógico informando se o arquivo é válido
Objetivos   : Válidar se o arquivo selecionado é válido
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        :
*------------------------------------------------------------------------------------*/
Static Function valFile()
   Local lRet := .F.           
   Local aDir
   
   //Obtem informações do arquivo
   aDir := Directory(cOrigPath)
   
   If len(aDir) > 0
      //Armazena o nome
      cFile := Upper(aDir[1][1]) //wfs
      //Verifica a extensão do arquivo
      If subStr(cFile,AT(".",cFile),len(cFile)) <> ".XLS"
         Alert(STR0091) //"Extensão do arquivo inválida."
         Return lRet
      EndIf
      //Armazena o caminho
      cOrigPath := subStr(cOrigPath,1,RAT("\",cOrigPath))   
      //Armazena o nome do arquivo sem a extensão
      cDBF := subStr(cFile,1,AT(".",cFile)-1)
      lRet := .T.
   Else
      Alert(STR0092) //"Arquivo não encontrado!"
   EndIf

Return lRet


/*------------------------------------------------------------------------------------
Funcao      : StruSQL
Parametros  : String contendo a estrutrura para a macro criar o arquivo DBF
Retorno     : 
Objetivos   : Obter a estrutura dos campos no SX3 para a macro criar um DBF com a estrutura compatível
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        : 
*------------------------------------------------------------------------------------*/
Static Function StruSQL()
   Local nTamanho
   Private cStru
                          
   //A estrura criada terá os sequinte forma
   //Nome do campo + tipo + tamanho           
   //Tipo: Char ou Decimal
   //Tamanho se tipo Char (x) se Decimal (x,x)
   //Ex. WK_NOME Char(30), WK_DEC DECIMAL (10,2)
   
   cStru := "WK_HAWB "  + convTipo(AVSX3("W8_HAWB"   ,AV_TIPO),"WK_HAWB") + "(" + alltrim(str(AVSX3("W8_HAWB"   ,AV_TAMANHO))) +If(AVSX3("W8_HAWB"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W8_HAWB" ,AV_DECIMAL)))+"),","),") 
   Do Case
      Case cMV_DESC == "0"  
         cStru += "WK_DESC_I "+ convTipo(AVSX3("B1_DESC",AV_TIPO),"WK_DESC_I") + "(" + "220" /* alltrim(str(AVSX3("B1_DESC"    ,AV_TAMANHO))) */ +If(AVSX3("B1_DESC"    ,AV_TIPO) == "N","," +alltrim(str(AVSX3("B1_DESC"    ,AV_DECIMAL)))+"),","),") 
      Case cMV_DESC == "1"
         cStru += "WK_DESC_I "+ convTipo(AVSX3("B1_DESC",AV_TIPO),"WK_DESC_I") + "(" + "220" /* alltrim(str(AVSX3("B1_DESC_I"  ,AV_TAMANHO))) */ +If(AVSX3("B1_DESC_I"  ,AV_TIPO) == "N","," +alltrim(str(AVSX3("B1_DESC_I"  ,AV_DECIMAL)))+"),","),")       
      Case cMV_DESC == "2"
         cStru += "WK_DESC_I "+ convTipo(AVSX3("B1_DESC",AV_TIPO),"WK_DESC_I") + "(" + "220" /* alltrim(str(AVSX3("B1_DESC_GI" ,AV_TAMANHO))) */ +If(AVSX3("B1_DESC_GI" ,AV_TIPO) == "N","," +alltrim(str(AVSX3("B1_DESC_GI" ,AV_DECIMAL)))+"),","),")       
      Case cMV_DESC == "3"
         cStru += "WK_DESC_I "+ convTipo(AVSX3("B1_DESC",AV_TIPO),"WK_DESC_I") + "(" + "220" /* alltrim(str(AVSX3("B1_DESC_P"  ,AV_TAMANHO))) */ +If(AVSX3("B1_DESC_P"  ,AV_TIPO) == "N","," +alltrim(str(AVSX3("B1_DESC_P"  ,AV_DECIMAL)))+"),","),")       
   EndCase   
   cStru += "WK_COD_I " + convTipo(AVSX3("B1_COD"   ,AV_TIPO),"WK_COD_I") + "(" + alltrim(str(AVSX3("B1_COD"   ,AV_TAMANHO))) +If(AVSX3("B1_COD"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("B1_COD" ,AV_DECIMAL)))+"),","),")    // Código do Item - CCH - 09/09/09
   cStru += "WK_NCM    "+ convTipo(AVSX3("W8_TEC"   ,AV_TIPO),"WK_NCM")  + "(" + alltrim(str(AVSX3("W8_TEC"   ,AV_TAMANHO)))  +If(AVSX3("W8_TEC"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W8_TEC" ,AV_DECIMAL)))+"),","),") 
   cStru += "WK_EX_NCM "+ convTipo(AVSX3("W8_EX_NCM"   ,AV_TIPO),"WK_EX_NCM") + "(" + alltrim(str(AVSX3("W8_EX_NCM"   ,AV_TAMANHO))) +If(AVSX3("W8_EX_NCM"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W8_EX_NCM" ,AV_DECIMAL)))+"),","),") 
   cStru += "WK_EX_NBM "+ convTipo(AVSX3("W8_EX_NBM"   ,AV_TIPO),"WK_EX_NBM") + "(" + alltrim(str(AVSX3("W8_EX_NBM"   ,AV_TAMANHO))) +If(AVSX3("W8_EX_NBM"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W8_EX_NBM" ,AV_DECIMAL)))+"),","),") 
   cStru += "WK_FABR "+ convTipo(AVSX3("A2_NOME"   ,AV_TIPO),"WK_FABR") + "(" + alltrim(str(AVSX3("A2_NOME"   ,AV_TAMANHO))) +If(AVSX3("A2_NOME"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("A2_NOME" ,AV_DECIMAL)))+"),","),")
   cStru += "WK_INVOICE "+ convTipo(AVSX3("W8_INVOICE"   ,AV_TIPO),"WK_INVOICE") + "(" + alltrim(str(AVSX3("W8_INVOICE"   ,AV_TAMANHO))) +If(AVSX3("W8_INVOICE"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W8_INVOICE" ,AV_DECIMAL)))+"),","),") 
   cStru += "WK_FORN "+ convTipo(AVSX3("A2_NOME"   ,AV_TIPO),"WK_FORN") + "(" + alltrim(str(AVSX3("A2_NOME"   ,AV_TAMANHO))) +If(AVSX3("A2_NOME"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("A2_NOME" ,AV_DECIMAL)))+"),","),") 
   cStru += "WK_MOEDA "+ convTipo(AVSX3("W9_MOE_FOB"   ,AV_TIPO),"W9_MOE_FOB") + "(" + alltrim(str(AVSX3("W9_MOE_FOB"   ,AV_TAMANHO))) +If(AVSX3("W9_MOE_FOB"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W9_MOE_FOB" ,AV_DECIMAL)))+"),","),")
   nTamanho := AVSX3("W8_UNID"   ,AV_TAMANHO) + AVSX3("AH_UMRES"   ,AV_TAMANHO) + 1// +1 para adicionar o caracter "-" separando os campos
   cStru += "WK_UNID Char" + "(" + alltrim(str(CorrigeTam(nTamanho))) +"),"
   cStru += "WK_QTDE "+ convTipo(AVSX3("W8_QTDE"   ,AV_TIPO),"WK_QTDE") + "(" + alltrim(str(AVSX3("W8_QTDE"   ,AV_TAMANHO))) +If(AVSX3("W8_QTDE"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W8_QTDE" ,AV_DECIMAL)))+"),","),") 
   cStru += "WK_PRECO "+ convTipo(AVSX3("W8_PRECO"   ,AV_TIPO),"WK_PRECO") + "(" + alltrim(str(AVSX3("W8_PRECO"   ,AV_TAMANHO))) +If(AVSX3("W8_PRECO"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W8_PRECO" ,AV_DECIMAL)))+"),","),")
   cStru += "WK_PEDIDO "+ convTipo(AVSX3("W8_PO_NUM"   ,AV_TIPO),"WK_PEDIDO") + "(" + alltrim(str(AVSX3("W8_PO_NUM"   ,AV_TAMANHO))) +If(AVSX3("W8_PO_NUM"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W8_PO_NUM" ,AV_DECIMAL)))+"),","),")
   cStru += "WK_POSICAO "+ convTipo(AVSX3("W8_POSICAO"   ,AV_TIPO),"WK_POSICAO") + "(" + alltrim(str(AVSX3("W8_POSICAO"   ,AV_TAMANHO))) +If(AVSX3("W8_POSICAO"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W8_POSICAO" ,AV_DECIMAL)))+"),","),")
   cStru += "WK_PGI_NUM "+ convTipo(AVSX3("W8_PGI_NUM"   ,AV_TIPO),"WK_PGI_NUM") + "(" + alltrim(str(AVSX3("W8_PGI_NUM"   ,AV_TAMANHO))) +If(AVSX3("W8_PGI_NUM"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W8_PGI_NUM" ,AV_DECIMAL)))+"),","),")
   cStru += "WK_INCOTER "+ convTipo(AVSX3("W9_INCOTER"   ,AV_TIPO),"WK_INCOTER") + "(" + alltrim(str(AVSX3("W9_INCOTER"   ,AV_TAMANHO))) +If(AVSX3("W9_INCOTER"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W9_INCOTER" ,AV_DECIMAL)))+"),","),") 
   cStru += "WK_ADICAO "+ convTipo(AVSX3("W8_ADICAO"   ,AV_TIPO),"WK_ADICAO") + "(" + alltrim(str(AVSX3("W8_ADICAO"   ,AV_TAMANHO))) +If(AVSX3("W8_ADICAO"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W8_ADICAO" ,AV_DECIMAL)))+"),","),") 
   cStru += "WK_SEQ_ADI "+ convTipo(AVSX3("W8_SEQ_ADI"   ,AV_TIPO),"WK_SEQ_ADI") + "(" + alltrim(str(AVSX3("W8_SEQ_ADI"   ,AV_TAMANHO))) +If(AVSX3("W8_SEQ_ADI"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W8_SEQ_ADI" ,AV_DECIMAL)))+"),","),") 
   cStru += "WK_CODFORN " + convTipo(AVSX3("W8_FORN"   ,AV_TIPO),"WK_CODFORN") + "(" + alltrim(str(AVSX3("W8_FORN"   ,AV_TAMANHO))) +If(AVSX3("W8_FORN"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W8_FORN" ,AV_DECIMAL)))+")",")") 
   
   IF EICLOJA()
      cStru += ", WK_LOJFORN " + convTipo(AVSX3("W8_FORLOJ"   ,AV_TIPO),"WK_LOJFORN") + "(" + alltrim(str(AVSX3("W8_FORLOJ"   ,AV_TAMANHO))) +If(AVSX3("W8_FORLOJ"   ,AV_TIPO) == "N","," +alltrim(str(AVSX3("W8_FORLOJ" ,AV_DECIMAL)))+")",")") 
   ENDIF
   
   //Ponto de entrada para personalizar a estrutura da Work a ser gerada pelo Excel
   If EasyEntryPoint("NFEEXCEL")
      ExecBlock("NFEEXCEL",.F.,.F.,"SET_ESTRUTURA_MACRO")
   EndIf

Return cStru

/*------------------------------------------------------------------------------------
Funcao      : convTipo
Parametros  : pTipo  - Tipo do campo no SX3 - N para numérico e C para caracter
              pCampo - Nome do campo que será criado
Retorno     : String com o tipo do campo no padrão SQL
Objetivos   : Converter o tipo do campo para o padrão SQL
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        : Usada na função SQLEstru
*------------------------------------------------------------------------------------*/
Static Function convTipo(pTipo,pCampo)
   Local cTipo := ""
   
   If pTipo == "N"
      cTipo := "Decimal"     
      //Caso o campo seja numérico, adiciona na variável private cNumFields
      //usada para infomar a macro quais campos são numéricos
      If pCampo <> NIL
         cNumFields += pCampo + "/"
      EndIf   
   Elseif pTipo == "C"
      cTipo := "Char"
   EndIF    

return cTipo   

/*------------------------------------------------------------------------------------
Funcao      : CorrigeTam 
Parametros  : Numérico com o tamanho do campoq será criado
Retorno     : Valor corrigido
Objetivos   : Verificar se um campo não está com tamanho maior que 254 caracteres
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        : Usada na função SQLEstru
*------------------------------------------------------------------------------------*/
Static Function CorrigeTam(nTamanho)
   if nTamanho > 254
      nTamanho := 254
   EndIF
Return nTamanho        

/*------------------------------------------------------------------------------------
Funcao      : AcertaChave 
Parametros  : cChave - String que será transformada no padrão existente na base de dados
                       e retirado o caracter "-" se existir
              nTam  - Tamanho que o campo deverá ter, acrescentando zeros a esquerda
              lZero - Valor lógico informando se deverá ser acrescentado zeros a esquerda         
Retorno     : Campo corrigido
Objetivos   : Transformar um valor obtido no XLS para o padrão existente no sistema
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        :
*------------------------------------------------------------------------------------*/
Static Function AcertaChave(cChave,nTam,lZero)
   Local cAux
   Default lZero := .F.
   
   If At("-",cChave) > 0
      cChave := SubStr(cChave,1,At("-",cChave)-1)
   EndIf
   If lZero   
      If nTam - len(cChave) > 0 
         cAux := StrZero(0,nTam-len(cChave))        
         cChave := cAux + cChave
      EndIf   
   EndIf
return cChave                                                

/*------------------------------------------------------------------------------------
Funcao      : ShowErrors
Parametros  : 
Retorno     : 
Objetivos   : Montar Dialog mostrando os erros do registro selecionado
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        :
*------------------------------------------------------------------------------------*/
Static Function ShowErrors()
   Local oDlg
   Local oSel       
   Local aCampos := {{"WK_LINHA" ,,"REGISTRO"},;
                     {"WK_SEQ"   ,,"SEQUENCIA"},;
                     {"WK_MOTIVO",,"DESCRIÇÃO"}}
   
   Local bOk := {|| oDlg:End()} 
   Local bCancel := {|| oDlg:End()}
   Local aCores := {{ "WKERRO->WK_ALERTA", "BR_AMARELO" } , { "!WKERRO->WK_ALERTA" , "BR_VERMELHO" } }  
                                                                        
   Local aButtons := {{"DBG09",{||Legenda("ERRO")},STR0106,STR0106}} //Legenda  
     
   Local aPos
   WKERRO->(dbSetFilter({|| alltrim(str(WKERRO->WK_LINHA)) == alltrim(str(WKDADOSXLS->(Recno())))}, "WK_LINHA = " + AllTrim(Str(WKDADOSXLS->(Recno()))) + " "))
   WKERRO->(dbGoTop())    

   DEFINE MSDIALOG oDlg TITLE STR0093 FROM DLG_LIN_INI-100,DLG_COL_INI TO (DLG_LIN_FIM-100)/2,DLG_COL_FIM-10 Pixel //"Não conformidades"
      aPos := PosDlg(oDlg)      
      if SetMDIChild()
         aPos[3] -= 5
      EndIf 

      oSel :=MsSelect():New("WKERRO",,,aCampos,@lInverte,@cMarca,aPos,,,,,aCores)      
   Activate MSDIALOG oDlg on Init EnchoiceBar(oDlg,bOk,bCancel,,aButtons) CENTERED 
   
   WKERRO->(dbClearFilter())
return 


/*------------------------------------------------------------------------------------
Funcao      : AtuDados
Parametros  : 
Retorno     : 
Objetivos   : Atualizar os dados obtidos no XLS na base de dados
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        : Versão beta, alguns campos não existem na planilha
*------------------------------------------------------------------------------------*/
Static Function AtuDados()
Local lEIJ //Armazena se o registro existe na tabela EIJ, para atualizar os campos
Local aOrd := SaveOrd({"SW8","EIJ","SW9"})
Local cReg
Local cTot := alltrim(str(WKDADOSXLS->(RecCount())))
Local aOrdSW9:= {} 
Local cLoja := ""
WKDADOSXLS->(dbGoTop())

ProcRegua(val(cTot))


Begin Transaction    
   While WKDADOSXLS->(!EOF())
      cReg := alltrim(str(WKDADOSXLS->(RECNO())))
      IncProc("Registro " + cReg + " de " + cTot )
      IF SW8->(dbSeek(xFilial("SW8")+AvKey(WKDADOSXLS->WK_HAWB,"W8_HAWB")+AvKey(WKDADOSXLS->WK_INVOICE,"W8_INVOICE")+AvKey(WKDADOSXLS->WK_PEDIDO,"W8_PO_NUM")+;
                                  AvKey(WKDADOSXLS->WK_POSICAO,"W8_POSICAO")+AvKey(WKDADOSXLS->WK_PGI_NUM,"W8_PGI_NUM")))
         
         lEIJ := EIJ->(dbSeek(xFilial("EIJ")+AvKey(SW8->W8_HAWB,"W8_HAWB")+AvKey(SW8->W8_GRUPORT,"EIJ_ADICAO")))
         
         IF EICLOJA() .And. Empty(cLoja := WKDADOSXLS->WK_LOJFORN)
         
            aOrdSW9:= SaveOrd({"SW9"})
            
            SW9->(DbSetOrder(1))
            IF SW9->(dbSeek(xFilial("SW9")+AvKey(WKDADOSXLS->WK_INVOICE,"W9_INVOICE")+AvKey(WKDADOSXLS->WK_CODFORN,"W9_FORN")))
              
               DO WHILE SW9->(!EOF()) .AND. xFilial("SW9") == SW9->W9_FILIAL .AND. DBFXLS->WK_INVOICE == SW9->W9_INVOICE .AND. DBFXLS->WK_CODFORN == SW9->W9_FORN
         
                  IF SW9->W9_HAWB == DBFXLS->WK_HAWB
                     cLoja:= SW9->W9_FORLOJ
                     EXIT
                  ENDIF
               
                  SW9->(DbSkip())
               ENDDO
         
            ENDIF
         
            RestOrd(aOrdSW9,.T.)
         
         ENDIF
         */
        
        If !Empty(WKDADOSXLS->WK_INCOTER)
            //TDF 06/12/2010 - ACRESCENTA O HAWB NA CHAVE DE BUSCA 
            IF SW9->(dbSeek(xFilial("SW9")+AvKey(WKDADOSXLS->WK_INVOICE,"W9_INVOICE")+AvKey(WKDADOSXLS->WK_CODFORN,"W9_FORN")+IF(EICLOJA(),cLoja,"")+AvKey(WKDADOSXLS->WK_HAWB,"W9_HAWB")))
               RecLock("SW9",.F.)
                  SW9->W9_INCOTER := alltrim(WKDADOSXLS->WK_INCOTER)
               MsUnlock("SW9")
            EndIF
         EndIf
        
         If !Empty(WKDADOSXLS->WK_ADICAO)
            RecLock("SW8",.F.)
               SW8->W8_ADICAO := alltrim(WKDADOSXLS->WK_ADICAO)
            MsUnlock("SW8")
         EndIf                                                
         
         If !Empty(WKDADOSXLS->WK_SEQ_ADI)
            RecLock("SW8",.F.)
               SW8->W8_SEQ_ADI := alltrim(WKDADOSXLS->WK_SEQ_ADI)
            MsUnlock("SW8")
         EndIf

      Else
         Alert(STR0094 + WKDADOSXLS->WK_HAWB) //"Erro ao localizar o processo "
      EndIf
      
      //Ponto de entrada para personalizar a importação de dados na base
      If EasyEntryPoint("NFEEXCEL")
         ExecBlock("NFEEXCEL",.F.,.F.,"IMPDADOS_BASE")
      EndIf      
      
      WKDADOSXLS->(dbSkip())
   EndDo        
End Transaction    

RestOrd(aOrd,.T.)

return      

/*------------------------------------------------------------------------------------
Funcao      : MontaMSG 
Parametros  : 
Retorno     : String com a mensagem que será enviada para o despachante, contendo os erros
              encontrados na planilha
Objetivos   : Montar mensagem com os erros encontrados na planilha
Autor       : Anderson Soares Toledo
Data/Hora   : 
Revisao     :
Obs.        :
*------------------------------------------------------------------------------------*/
Static Function MontaMSG()
   Local cMSG                                
              
   WKDADOSXLS->(dbGoTop())
   
   cMSG := STR0095 + ENTER + ENTER //"Sr(a) Despachante:"
   cMSG += STR0096 + alltrim(WKDADOSXLS->WK_HAWB)  + ENTER //"Foram encontradas as seguintes divergências no processo "
      
   While WKDADOSXLS->(!EOF())
      //Verifica se o registro contem erros
      If !Empty(WKDADOSXLS->WK_ERRO)
         // Caso a mensagem contenha mais de 64000 caracteres, a mensagem será truncada para evitar 'String Overflow'
         if len(cMSG) < 64000
            cMSG += ENTER // pula  linha separando os itens
                                                        
            cMSG += STR0097 + alltrim(WKDADOSXLS->WK_INVOICE) + STR0098 + alltrim(WKDADOSXLS->WK_PEDIDO) + STR0099 + alltrim(WKDADOSXLS->WK_POSICAO) + ENTER //"Invoice: ", " Pedido: " , " Posição: "
            cMSG += STR0100 + alltrim(WKDADOSXLS->WK_DESC_I)+ STR0101 + alltrim(WKDADOSXLS->WK_NCM) + ENTER //"Item: ", " NCM: "
         
            //Filtra a work com o registro corrente da WKDADOS XLS
            WKERRO->(dbSetFilter({|| alltrim(str(WKERRO->WK_LINHA)) == alltrim(str(WKDADOSXLS->(Recno())))}, "WK_LINHA = " + AllTrim(Str(WKDADOSXLS->(Recno()))) + " "))
            WKERRO->(dbGoTop())    
         
            While WKERRO->(!EOF())
               cMSG += alltrim(WKERRO->WK_MOTIVO) + ENTER                        
               WKERRO->(dbSkip())
            EndDo 
            WKERRO->(dbClearFilter())
         EndIf                  
      EndIf
      WKDADOSXLS->(dbSkip())
   EndDo
   cMSG += ENTER + STR0010// "Mensagem gerada automaticamente pelo SIGAEIC."

return cMSG                    

/*------------------------------------------------------------------------------------
Funcao      : VerifSeq
Parametros  : 
Retorno     : 
Objetivos   : Verificar se a sequencia das Adições e da quebras das adições estão corretas 
Autor       : Anderson Soares Toledo
Data/Hora   : 30/10/08
Revisao     :
Obs.        : 
*------------------------------------------------------------------------------------*/
Static Function VerifSeq()
   Local aAdicao := {}
   Local lErro
   Local x,j
   Local nTam
   Local aConf   
   
   DBFXLS->(dbGoTop())
   
   While DBFXLS->(!EOF())
      If aScan(aAdicao,{|x| x == val(DBFXLS->WK_ADICAO)}) == 0
         aAdd(aAdicao, val(DBFXLS->WK_ADICAO))
      EndIf
      DBFXLS->(dbSkip())
   EndDo                  

   aSort(aAdicao)
   nTam := len(aAdicao)
   For x := 1 to nTam
      if aAdicao[x] <> x 
         Alert(STR0102) //"Erro na Adição, não obedece uma sequência."
         lErro := .T.
         return lErro
      EndIf
   Next   
   
   DBFXLS->(dbGoTop())  

   Private aSeqAdi[nTam][1]
   
   For x:= 1 to len(aAdicao)   
      While DBFXLS->(!EOF())
         nAdicao := val(DBFXLS->WK_ADICAO)                
         if len(aSeqAdi[nAdicao]) == 1
            if aSeqAdi[nAdicao][1] == NIL
               aSeqAdi[nAdicao][1] := val(DBFXLS->WK_SEQ_ADI)
            Else
               aAdd(aSeqAdi[nAdicao],val(DBFXLS->WK_SEQ_ADI))            
            EndIf   
         Else
            aAdd(aSeqAdi[nAdicao],val(DBFXLS->WK_SEQ_ADI))
         EndIf
         DBFXLS->(dbSkip())
      EndDo
   Next   

   aSort(aSeqAdi)
   For x := 1 to len(aSeqAdi)
      aSort(aSeqAdi[x])
      For j:= 1 to len(aSeqAdi[x])
         if aSeqAdi[x][j] <> j
            Alert(STR0103) //"Erro na sequência da adição, não respeita uma ordem."
            lErro := .T.                                                 
            return lErro
         EndIf
      Next         
   Next   
   
Return lErro                                          


/*------------------------------------------------------------------------------------
Funcao      : AltCaracter
Parametros  : cFile - Nome do arquivo que será salvo
Retorno     : String com o nome do arquivo corrigido
Objetivos   : Retirar caracteres não reconhecidos pelas chamadas do Protheus
Autor       : Anderson Soares Toledo
Data/Hora   : 30/10/08
Revisao     :
Obs.        : 
*------------------------------------------------------------------------------------*/
Static Function AltCaracter(cFile)
   cFile := alltrim(cFile)
   cFile := strTran(cFile,"'","_")
   cFile := strTran(cFile,"/","_")
   cFile := strTran(cFile,"\","_")
   cFile := strTran(cFile,"(","_")
   cFile := strTran(cFile,")","_")
   cFile := strTran(cFile,",","_")
   cFile := strTran(cFile,";","_")
   cFile := strTran(cFile,"*","_")
   cFile := strTran(cFile,"$","_")
   cFile := strTran(cFile,"@","_")
   cFile := strTran(cFile,"!","_")  
   cFile := strTran(cFile,"|","_")                               
   cFile := strTran(cFile,":","_")  
   cFile := strTran(cFile,"?","_")  
   cFile := strTran(cFile,"<","_")  
   cFile := strTran(cFile,">","_")  
   cFile := strTran(cFile,'"',"_")  
   cFile := strTran(cFile,"-","_")
   cFile := strTran(cFile," ","_")
return cFile
         

/*------------------------------------------------------------------------------------
Funcao      : ExistFile
Parametros  : 
Retorno     : 
Objetivos   : Verificar se os arquivos necessários existem no cliente, caso negativo, copiar do servidor
Autor       : Anderson Soares Toledo
Data/Hora   : 30/10/08
Revisao     : 
Obs.        : 
*------------------------------------------------------------------------------------*/
Static Function ExistFile()
   Local lRet := .T.
   Local cPath := GetSrvProfString("STARTPATH","")
   
   If !lIsDir(cTempDbf)  //RMD - 11/12/2012
      MakeDir(cTempDbf)
   EndIf
   
   If !File(cTempDbf+"nfe.xla")   //RMD - 11/12/2012
      If File(GetSrvProfString("STARTPATH","")+"nfe.xla")
         If !CpyS2T(cPath+"nfe.xla",cTempDbf,.F.)  //RMD - 11/12/2012
            Alert(STR0104 + "nfe.xla") // "Erro ao copiar o arquivo nfe.xla
            lRet := .F.
         EndIf           
      Else
         Alert(StrTran(STR0105,"###","nfe.xla")) // "Arquivo nfe.xla não encontrado no servidor, contate o Administrador."
         lRet :=  .F.   
      EndIf
   EndIf
   
   If !File(cTempDbf+"nfe.xls")   //RMD - 11/12/2012
      If File(cPath+"nfe.xls")
         If !CpyS2T(cPath+"nfe.xls",cTempDbf,.F.)  //RMD - 11/12/2012
            Alert(STR0104 + "nfe.xls") //"Erro ao copiar o arquivo nfe.xls
            lRet := .F.
         EndIf   
      Else
         Alert(StrTran(STR0105,"###","nfe.xls")) // "Arquivo nfe.xls não encontrado no servidor, contate o Administrador."         
         lRet := .F.
      EndIf      
   EndIf   
return lRet
   

/*------------------------------------------------------------------------------------
Funcao      : Legenda
Parametros  : cOrigem, origem da chamada da função 
                       ITENS - Tela de Dados obtidos XLS
                       ERRO  - Tela de Detalhe das não-conformidades encontradas
Retorno     : 
Objetivos   : Apresentar tela com legenda da MsSelect 
Autor       : Anderson Soares Toledo
Data/Hora   : 30/10/08
Revisao     :
Obs.        : 
*------------------------------------------------------------------------------------*/
Static  Function Legenda(cOrigem)
   if UPPER(cOrigem) == "ITENS"
      BrwLegenda(STR0106,STR0107,{	{"BR_VERDE"   ,STR0109},;  // Nenhum erro encontrado
                                    {"BR_VERMELHO",STR0110}} ) //"Erro/Alerta encontrado"
   ElseIf UPPER(cOrigem) == "ERRO"                                                             
      BrwLegenda(STR0106,STR0108,{	{"BR_AMARELO" ,STR0111}    ,;  //"Mensagem de Alerta, apenas informativa"
                                    {"BR_VERMELHO",STR0112}} )     //"Erro, necessário a correção para prosseguir"  
   EndIf   
return
                                                                                                   

/*------------------------------------------------------------------------------------
Funcao      : ExisteNF
Parametros  : 
Retorno     : 
Objetivos   : Verificar se o processo já não exite NF
Autor       : Anderson Soares Toledo                                          
Data/Hora   : 30/10/08
Revisao     : ISS 13/12/10 - Incluido tratamento caso o sistema tenha geração de nota de despesa (NFD)
Obs.        : 
*------------------------------------------------------------------------------------*/
Static Function ExisteNF(pProcesso)
   Local aOrd
   Local lRet := .F.
   
   aOrd := SaveOrd({"SF1"})   
                                                     
   SF1->(dbSetOrder(5)) //xFilial+F1_HAWB

   lRet := SF1->(dbSeek(xFilial("SF1")+AvKey(pProcesso,"F1_HAWB")))
            
   //ISS - 13/12/10 - Incluido tratamento caso o sistema tenha geração de nota de despesa (NFD)
   If lCposNFDesp .AND. lRet
      lRet := ExistHAWBNFE(AvKey(pProcesso,"F1_HAWB"))
   EndIf   
            
   RestOrd(aOrd,.T.)
return lRet
