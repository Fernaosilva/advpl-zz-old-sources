#Include "EECDU400.Ch"
#Include "FILEIO.Ch"
#include "EEC.CH"
#Include "TOPCONN.ch"

#define ENTER CHR(13)+CHR(10)

/*
Programa   : EECDU400()
Objetivo   : Efetuar a geração e transmissão dos arquivos xml de integração DUE (Declaracao Unica de Exportacao)
Autor      :
Data       : 17/05/2017
*/
Function EECDU400()
   Local cArqXMLDUE   := ""
   Local cMsgStop     := ""
   Local cBuffer      := ""

   Private cMsgCpoDUE := ""
   Private lFlagdue3  := AvFlags("DU-E3")

   Begin Sequence

        // PONTO DE ENTRADA PADRÃO ROTINA
        If EasyEntryPoint("EECDU400")
            ExecBlock("EECDU400",.f.,.f.,"INICIO")
        EndIf

        //Atualizar o status para verificar inconsistências impeditivas de geração do arquivo
        DU400GrvStatus()

        If AvFlags("DU-E2")
            //Não permitir a transmissão caso o status seja diferente de 3=Aguardando Transmissão e 4=Aguardando Retificação
            If !Empty(cMsgCpoDUE)
                cMsgStop   := cMsgCpoDUE //WHRS TE-5041 542634 - Permitir retificação da DUE
                cMsgCpoDUE := ""
                AVGetSvLog(STR0002,cMsgStop,{7,15})    //Existem itens sem nota fiscal de Saída neste processo, portanto a Declaração Única de Exportação não poderá ser gerada!
                Break
            EndIf
        Else
            If !Empty(cMsgCpoDUE) .Or. (EEC->EEC_STTDUE <> "3" .And. EEC->EEC_STTDUE <> "4")
                If (EEC->EEC_STTDUE <> "3" .And. EEC->EEC_STTDUE <> "4")
                    cMsgStop := STR0037 + ENTER + cMsgCpoDUE //"O atual status do processo não permite a transmissão da DU-E."
                Else
                    cMsgStop   := cMsgCpoDUE
                EndIf
                cMsgCpoDUE := ""
                AVGetSvLog(STR0002,cMsgStop,{7,15})    //Existem itens sem nota fiscal de Saída neste processo, portanto a Declaração Única de Exportação não poderá ser gerada!
                Break
            EndIf
        EndIf

        //"Esta funcionalidade irá criar o XML utilizado na integração da declaração unica de exportação. Deseja prosseguir com a criação do XML?"###"Declaração Única de Exportação"
        If MsgYesNo(STR0003,STR0001)
            
            if lFlagdue3

                // chama gravação das EK's
                EECDU100GRV( 1, EEC->EEC_FILIAL, EEC->EEC_PREEMB, "" , __cUserID , dDataBase, cBuffer )
            
            Else

                //Carrega Buffer com dados da declaração
                cBuffer := EasyExecAHU("DUE_CNF")
                cBuffer := EncodeUTF8(cBuffer)
                cBuffer := StrTran(cBuffer,"&","e")

            endif

        EndIf

        //"Deseja transmitir esta Declaração Única de Exportação?"###"Declaração Única de Exportação"
        if MsgYesNo(STR0004,STR0001)
            If  lFlagdue3 
                if xSeekEK0(1, EEC->EEC_FILIAL + EEC->EEC_PREEMB,.T.)
                    IF VldDUETrmt(EEC->EEC_FILIAL, EEC->EEC_PREEMB)
                        Help( ,, 'HELP',STR0002, "Já foi realizado uma transmissão para uma sequência acima do processo " + Alltrim(EEC->EEC_PREEMB) , 1, 0)
                    Else
                        cBuffer := EasyExecAHU("DUE3")
                        cBuffer := EncodeUTF8(cBuffer)
                        cBuffer := StrTran(cBuffer,"&","e")

                        GerXMLDue(cBuffer)
                    endif
                Else
                    Help( ,, 'HELP',STR0002, "Não foi gerado uma nova declaração, então acesse a rotina Transmissão DUE para definir qual delas será transmitida!" , 1, 0)
                endif
            Else
                GerXMLDue(cBuffer)
            EndIf
        EndIf

        // PONTO DE ENTRADA PADRÃO ROTINA
        If EasyEntryPoint("EECDU400")
            ExecBlock("EECDU400",.f.,.f.,"FIM")
        EndIf

        //Atualizar o status para verificar inconsistências impeditivas de geração do arquivo
        DU400GrvStatus()

   End Sequence
Return
/**
Função para gerar o arquivo xml e transmitir o mesmo
**/
Function GerXMLDue(cBuffer)
Local hFile
Local cDirGerados := "\comex\due"
Local cId         := "01"
Local cProcesso   := Alltrim(AvAltCarac(EEC->EEC_PREEMB))
Local cArquivo

Local aDirect := {}
Local nSeq

Begin Sequence

   //Verifica e cria os diretórios se não existirem
   If !ExistDir(cDirGerados)
      If MakeDir(cDirGerados) <> 0
         MsgInfo(STR0005,STR0002)//"O sistema não pode criar os diretórios necessários para a geração do arquivo de integração"###"Atenção"
         Break
      EndIf
   EndIf

   //Obter o próximo ID verificando arquivos existentes no diretório
   aDirect := Directory(Alltrim(cDirGerados)+"\*.xml")
   nSeq    := 1
   If(nPosPrc := aScan(aDirect,{|x|Left(x[1],Len(cProcesso)) == cProcesso  }) ) > 0
      nSeq := Val(Substr(aDirect[nPosPrc][1],Len(cProcesso)+1,2))
      Do while nPosPrc <= Len(aDirect)
         If Left(aDirect[nPosPrc][1],Len(cProcesso)) == cProcesso
            nPosPrc++
            nSeq++
         Else
            EXIT
         EndIf
      EndDo
   EndIf
   cId := Alltrim(StrZero(nSeq,2))

   cArquivo := cDirGerados + "\" + cProcesso + cId + ".xml"

   //Cria o arquivo
   hFile := FCreate(cArquivo, FC_READONLY)
   If hFile == -1
      MsgInfo(STR0006 + Str(FERROR()),STR0002) //"O arquivo não pode ser criado! Erro: " ### "Atenção"
      cProcesso := ""
      cArquivo  := ""
      Break
   EndIf

   //Escreve no arquivo
   If FWrite(hFile, cBuffer, Len(cBuffer)) < Len(cBuffer)
      MsgInfo(STR0007,STR0002) //O arquivo não pode ser gravado. ### "Atenção"
      FErase(cArquivo)
      cProcesso := ""
      Break
   EndIf

   //Fecha o arquivo
   FClose(hFile)
   If MsgYesNo(STR0008 + CHR(13) + CHR(10) + ;//"Arquivo gerado com sucesso em: "
               cArquivo + CHR(13) + CHR(10) + ;
               STR0009, STR0001)//"Deseja visualizar o arquivo agora?"###"Declaração Única de Exportação"
      ShellExecute("open", GetSrvProfString("ROOTPATH","") + cArquivo,"", "", 1)
   EndIf

End Sequence

//if MsgYesNo(STR0004,STR0001)//"Deseja transmitir esta Declaração Única de Exportação?"###"Declaração Única de Exportação"
    EnvXMLDue(cArquivo)
//EndIf

Return //cArquivo
/*
Função     : EnvXMLDue()
Objetivo   : Fazer a transmissao do XML da DUE via Integrador JAVA
Parâmetros : cArqXMLDUE - Caminho do arquivo xml gerado
Retorno    :
Autor      : THTS - Tiago Henrique Tudisco dos Santos
Data       : 18/05/2017
*/
Static Function EnvXMLDue(cArqXMLDUE)
Local lRet      := .T.
Local cDirTemp  := GetTempPath(.T.)
Local cDirClient:= GetClientDir()
Local cDirXMLDue:= GetSrvProfString("ROOTPATH","")
Local cXML      := Right(cArqXMLDUE , Len(cArqXMLDUE ) - Rat("\", cArqXMLDUE ))
Local cProcesso := Left(cXML , Rat(".", cXML ) -1 )
Local cDirIni   := "\comex\due\DUE_" + cProcesso + "\"
Local cCompName :=  GetComputerName()
Local cDirGerado:= cCompName+"\Gerado\"
Local cDirEnviad:= cCompName+"\Enviado\"
Local cDirRetorn:= cCompName+"\Retorno\"
Local cSrvGerado:= "\comex\due\Enviado\"
Local cSrvRetorn:= "\comex\due\Retorno\"
Local cDirJar   := "Jar\"
Local cDirUnzip := "Unzip\"
Local cRetDue   := "RET_DUE_" + cProcesso
Local cEnvDue   := ""
Local cBat      := ""
Local cConfWeb  := ""

Private oUserParams:= EASYUSERCFG():New("EECDU400")

Begin Sequence

If EasyGParam("MV_EEC0054",,1) == 1 .And. !MsgNoYes(STR0032 + ENTER +; //"O sistema está configurado para integração com a Base de Testes do Portal Único."
                                                   STR0033 + ENTER +; //"Qualquer integração para a Base de Testes não terá qualquer efeito legal e não deve ser utilizada em um ambiente de produção."
                                                   STR0034 + ENTER +; //"Para integrar com a Base Oficial (Produção) do Portal Único, altere o parâmetro 'MV_EEC0054' para 2."
                                                   STR0035,STR0002) //"Deseja prosseguir?"###Atenção
    lRet := .F.
EndIf

If  lRet .And. EditConfigs()
    cDirTemp := If(!Empty(oUserParams:LoadParam("DIRTEMP","","EECDU400")),oUserParams:LoadParam("DIRTEMP"), cDirTemp) + "DUE\"

    //Cria a estrutura de pastas necessarias para execucao
    lRet := CriaPastas(cDirTemp,cDirJar,cDirGerado,cDirEnviad,cDirRetorn,cDirIni,cCompName,cSrvGerado,cSrvRetorn,cDirUnzip)
    
    cConfWeb := ConfiguracoesWeb(cDirTemp + cDirJar) //MCF - 22/11/2017
    If Empty(cConfWeb)
       MsgInfo("Não foi possível criar o arquivo WebNavigation-PortalUnico-Enviroment.ini" ,STR0002)
       lRet := .F.
    EndIf

    If lRet .And. File(cDirClient + "Smartclient.exe")

        cEnvDue  := AE100GrInt(cDirTemp,cArqXMLDUE,cDirIni) //Gera arquivo zip para integracao no java
        If !Empty(cEnvDue)

            Processa({|| lRet := ExecTransm(cDirClient, cDirTemp, cDirJar, cDirGerado, cDirXMLDue, cDirIni,cEnvDue + ".zip")},"Efetuando transmissão do arquivo solicitado...") //"Efetuando transmissão do arquivo solicitado..."
            If lRet
                AvCpyFile(cDirTemp + cDirRetorn + cRetDue + ".zip", cSrvRetorn + cRetDue + ".zip",,.F.) //Copia arquivo de retorno para pasta Retorno do Servidor
                AvCpyFile(cDirIni + cEnvDue + ".zip", cSrvGerado + cEnvDue + ".zip",,.T.) //Copia arquivo de envio para pasta Gerado do Servidor
                EasyUnZip( cRetDue + ".zip", cDirTemp + cDirRetorn ,cDirTemp + cDirRetorn + cDirUnzip,.F.)
                EasyUnZip( "DUE_"+cProcesso + ".zip", cDirTemp + cDirRetorn + cDirUnzip,cDirTemp + cDirRetorn + cDirUnzip,.F.)
                If ExistDir(cDirIni)
                    DirRemove(cDirIni)
                EndIf
                ProcRetDue(cDirTemp + cDirRetorn + cDirUnzip,cProcesso) //Processa arquivo de retorno
            EndIf
        Else
            MsgInfo(STR0010,STR0002)//"Não foi possível a geração do arquivo zip para integração."###"Atenção"
        EndIf
    Else
        If ExistDir(cDirIni)
            DirRemove(cDirIni)
        EndIf
        If lRet
            MsgInfo(STR0011,STR0002)//"Atalho configurado incorretamente! Verifique no atalho do smartclient a propriedade 'Iniciar em: '(Digite o diretório do smartclient)"###"Atenção"
        EndIf
    EndIf
EndIf

End Sequence

Return

/*
Função     : ExecTransm()
Objetivo   : Executar o integrador Java
Parâmetros : cDirClient - Diretorio onde se encontra o smartclient do protheus
             cDirTemp   - Diretorio temp da maquina que esta executando a aplicacao
             cDirJar    - Diretorio onde sera copiado o arquivo jar
             cDirGerado - Diretorio onde sera copiado o arquivo zip
             cDirXMLDue - Diretorio onde esta o protheus_data
             cDirIni    - Diretorio onde será gerado o arquivo .ini
             cEnvDue    - Nome do arquivo zip
Retorno    :
Autor      : THTS - Tiago Henrique Tudisco dos Santos
Data       : 22/05/2017
*/
Static Function ExecTransm(cDirClient, cDirTemp, cDirJar, cDirGerado, cDirXMLDue, cDirIni,cEnvDue)
Local lRet := .T.
Local cNameInteg := "" //Integrador que sera executado
Local cIntegProd := "tr-sw-web-solution-due.jar" //Nome que devera ter o integrador de producao
Local cIntegTest := "tr-sw-web-solution-due-teste.jar" //nome que deverá ter o integrador de teste que faz a simulação da transmissao (Sem validade com o portal da DUE)
Local cJavaParam := If(!Empty(oUserParams:LoadParam("DIRJAVA","","EECDU400")),oUserParams:LoadParam("DIRJAVA"), "Java.exe")
Local cArqBat
Local cBat
Local cDir

ProcRegua(0)

//THTS - 02/03/2018 - Verifica se existe o integrador de teste. Quando ele existir, a transmissao ira sempre utilziar o teste, caso não exista será executado o integrador padrão.
If File(cDirClient + cIntegTest)
    cNameInteg := cIntegTest
Else
    cNameInteg := cIntegProd
EndIf

If File(cDirClient + cNameInteg)
    AvCpyFile(cDirClient + cNameInteg, cDirTemp + cDirJar + cNameInteg,,.F.)
Else
    lRet := .F.
    MsgInfo(STR0012,STR0002)//"Integrador Java não localizado no diretório SmartClient."###"Atenção"
EndIf
If lRet .And. File(cDirIni + cEnvDue)
    AvCpyFile(cDirIni + cEnvDue, cDirTemp + cDirGerado + cEnvDue,,.F.)
Else
    lRet := .F.
    MsgInfo(STR0013,STR0002)//"O arquivo a ser enviado na integração não foi localizado."###"Atenção"
EndIf

nPosTeste := At("\", cDirTemp) //MCF - 24/11/2017 - Execução do arquivo java em diretório remoto
cDir := Left(cDirTemp, nPosTeste)

If lRet
    //Cria o arquivo .bat para executar o integrador da DUE
    If File(cDirTemp + "ExecInteg.bat")
        Ferase(cDirTemp + "ExecInteg.bat")
    EndIf
    If File(cDirTemp + cDirJar + "IntegracaoDUE.txt")
        FErase(cDirTemp + cDirJar + "IntegracaoDUE.txt")
    EndIF

    cBat := "Echo Executando Integrador " + ENTER
    cBat += "cd " + cDirTemp + cDirJar + ENTER
    cBat += '"' + cJavaParam + '"' + " -jar " + cNameInteg + " " + cDirTemp + cDirGerado + cEnvDue
    cBat += " >> log.txt" + ENTER
    cBat += "Echo Fim da integracao" + ENTER
    cBat += "Echo > IntegracaoDUE.txt"

    cArqBat := FCreate(cDirTemp + "ExecInteg.bat")
    fWrite(cArqBat, cBat)
    fClose(cArqBat)
    shellExecute("Open", "cmd.exe", ' /k "'  + cDirTemp + 'ExecInteg.bat"', cDir, 0 )
    Processa({|lEnd| lRet := ExecIntJav((cDirTemp + cDirJar + "IntegracaoDUE.txt"),@lEnd) }, STR0014)//"Executando integrador..."
    Ferase(cDirTemp + "ExecInteg.bat")

EndIf

Return lRet

/*
Função     : AE100GrInt()
Objetivo   : Criar arquivo .Zip com a estrutura necessaria para executar o integrador java
Parâmetros : cDirTemp   - Diretorio temp da maquina que esta executando a aplicacao
             cArqXMLDUE - Arquivo XML gerado para Transmissao
Retorno    : lRet - determina se a estrutura de arquivos foi gerada corretamente
Autor      : THTS - Tiago Henrique Tudisco dos Santos
Data       : 19/05/2017
*/
Static Function AE100GrInt(cDirTemp,cArqXMLDUE,cDirIni)
Local oError    := AvObject():New()
Local cXML      := Right(cArqXMLDUE , Len(cArqXMLDUE ) - Rat("\", cArqXMLDUE ))
Local cProcesso := Left(cXML , Rat(".", cXML ) -1 )
Local cEnvDue   := "ENV_DUE_" + cProcesso
Local cArqIni

cArqIni := GeraArqIni(cDirIni,cArqXMLDUE)

If !Empty(cArqIni) .And. AvCpyFile(cArqXMLDUE,cDirIni+ cXML,,.F.)
    If EasyZIP("DUE_" + cProcesso,cDirIni,cDirTemp,oError,.T. ) //gera arquivo Zip
        fErase(cDirIni+cArqIni)
        fErase(cDirIni+cXML)
        EasyZIP(cEnvDue,cDirIni,cDirTemp,oError,.T. ) //gera arquivo Zip
        fErase(cDirIni+"DUE_" + cProcesso + ".zip")
    Else
        MsgInfo(STR0015,STR0002)//"Não foi possível gerar o arquivo zip."###"Atenção"
        cEnvDue := ""
    EndIf
Else
    MsgInfo(STR0016,STR0002)//"Não foi possível gerar o arquivo de configuração."###"Atenção"
    cEnvDue := ""
EndIf

Return cEnvDue

/*
Função     : GeraArqIni()
Objetivo   : Criar arquivo .Ini
Parâmetros : cDirIni   - Diretorio temp da maquina que esta executando a aplicacao
             cArqXMLDUE - Arquivo XML gerado para Transmissao
Retorno    : cRet - Nome do arquivo .ini gerado. Caso não gere o arquivo, retorna em branco
Autor      : THTS - Tiago Henrique Tudisco dos Santos
Data       : 19/05/2017
*/
Static Function GeraArqIni(cDirIni,cArqXMLDUE)
Local cRet := ""
Local cIni := ""
Local cArqIni
Local cXML      := Right(cArqXMLDUE , Len(cArqXMLDUE ) - Rat("\", cArqXMLDUE ))
Local cProcesso := Left(cXML , Rat(".", cXML ) -1 )
Local cUrlPrd   := "https://portalunico.siscomex.gov.br" //Url para o portal de producao
Local cUrlTst   := "https://val.portalunico.siscomex.gov.br" //Url para o portal de Testes/Homologacao

cIni := "[config]"                                      + ENTER
cIni += "method=sendDue"                                + ENTER
//Define se sera executada a integracao em embiente de producao ou homologacao
If EasyGParam("MV_EEC0054",,1) == 2 //Producao
    cIni += "environment=production"                        + ENTER
    cIni += "url=" + cUrlPrd                                + ENTER
Else //Teste
    cIni += "environment=training"                          + ENTER
    cIni += "url=" + cUrlTst                                + ENTER
EndIf
cIni += ""                                              + ENTER
cIni += "[params]"                                      + ENTER
if AvFlags("DU-E2") .or. lFlagdue3
    cIni += "due="          + Alltrim(EEC->EEC_NRODUE)      + ENTER //WHRS TE-5041 542634 - Permitir retificação da DUE
    cIni += "ruc="          + Alltrim(EEC->EEC_NRORUC)      + ENTER
Else
    cIni += "due="          + ""      + ENTER //WHRS TE-5041 542634 - Permitir retificação da DUE
    cIni += "ruc="          + ""      + ENTER
endif
cIni += "id_embarque='" + EEC->EEC_PREEMB + "'"         + ENTER
cIni += "id_filial="    + xFilial("EEC")                + ENTER
cIni += "xml_name="     + cXML                          + ENTER
cIni += ""                                              + ENTER
cIni += "[WebClientOptions]"                            + ENTER

//Verifica se possui proxy cadastrado
If !Empty(oUserParams:LoadParam("PROXYURL","","EECDU400"))
    cIni += "proxy.enabled=TRUE"                        + ENTER
    //cIni += "proxy.type=NTLM"                           + ENTER
    cIni += "proxy.host=" + Alltrim(oUserParams:LoadParam("PROXYURL","","EECDU400")) + ENTER
    cIni += "proxy.port=" + Alltrim(oUserParams:LoadParam("PROXYPRT","","EECDU400")) + ENTER
    cIni += "proxy.user=" + Alltrim(oUserParams:LoadParam("PROXYUSR","","EECDU400")) + ENTER
    cIni += "proxy.pass=" + Alltrim(oUserParams:LoadParam("PROXYPSS","","EECDU400")) + ENTER
Else
    cIni += "proxy.enabled=FALSE"                       + ENTER
EndIf
//o tempo do Timeout e definido em segundos
cIni += "connectionRequestTimeout=60"                   + ENTER
cIni += "connectionTimeout=60"                          + ENTER
cIni += "socketTimeout=60"                              + ENTER

cArqIni := fCreate(cDirIni + cProcesso + ".ini")
If cArqIni != -1
    fWrite(cArqIni,cIni)
    fClose(cArqIni)
    cRet := cProcesso + ".ini"
EndIf

Return cRet

/*
Função     : CriaPastas()
Objetivo   : Criar a estrutura de pastas necessarias para execucao do integrador da DUE
Parâmetros : cDirTemp   - Diretorio principal a ser gerado na pasta temp (\temp\DUE\)
             cDirJar    - Diretorio onde ficara o arquivo .jar (\temp\Due\jar\)
             cDirGerado - Diretorio onde ficara os arquivos gerados para envio (\temp\Due\nome_maquina\Gerado)
             cDirEnviad - Diretorio onde ficara os arquivos já Enviados (\temp\Due\nome_maquina\Enviado)
             cDirRetorn - Diretorio onde ficara os arquivos de Retorno do Integrador (\temp\Due\nome_maquina\Retorno)
             cDirIni    - Diretorio onde sera gerado o arquivo .ini
             cCompName  - Nome da maquina
Retorno    : lRet       - Retorna .T. se criou a estrutura de pastas corretamente
Autor      : THTS - Tiago Henrique Tudisco dos Santos
Data       : 19/05/2017
*/
Static Function CriaPastas(cDirTemp,cDirJar,cDirGerado,cDirEnviad,cDirRetorn,cDirIni,cCompName,cSrvGerado,cSrvRetorn,cDirUnzip)
Local lRet := .T.

//Verifica se existe a pasta due dentro da Temp
If !ExistDir(cDirTemp) // \temp\due\
    If MakeDir(cDirTemp) <> 0
        MsgInfo(STR0017 + ENTER +; //"O sistema não pode criar os diretórios necessários para a transmissão do arquivo."
                cDirTemp,STR0002)//###"Atenção"
        lRet := .F.
    EndIf
EndIf

If lRet .And. !ExistDir(cDirTemp + cCompName) // \temp\due\nome_maquina\
    If MakeDir(cDirTemp + cCompName) <> 0
        MsgInfo(STR0017 + ENTER +; //"O sistema não pode criar os diretórios necessários para a transmissão do arquivo."
                cDirTemp + cCompName,STR0002)//###"Atenção"
        lRet := .F.
    EndIf
EndIf

If lRet .And. !ExistDir(cDirTemp + cDirJar) // \temp\due\jar\
    If MakeDir(cDirTemp + cDirJar) <> 0
        MsgInfo(STR0017 + ENTER +; //"O sistema não pode criar os diretórios necessários para a transmissão do arquivo."
                cDirTemp + cDirJar,STR0002)//###"Atenção"
        lRet := .F.
    EndIf
EndIf

If lRet .And. !ExistDir(cDirTemp + cDirJar + "ConfiguracoesWeb",,.F.) // \temp\due\jar\ConfiguracoesWeb //MCF - 22/11/2017
    If MakeDir(cDirTemp + cDirJar + "ConfiguracoesWeb",,.F.) <> 0
        MsgInfo(STR0017 + ENTER +; //"O sistema não pode criar os diretórios necessários para a transmissão do arquivo."
                cDirTemp + cDirJar + "ConfiguracoesWeb",STR0002)//###"Atenção"
        lRet := .F.
    EndIf
EndIf

If lRet .And. !ExistDir(cDirTemp + cDirGerado) // \temp\due\nome_maquina\Gerado
    If MakeDir(cDirTemp + cDirGerado) <> 0
        MsgInfo(STR0017 + ENTER +; //"O sistema não pode criar os diretórios necessários para a transmissão do arquivo."
                cDirTemp + cDirGerado,STR0002)//###"Atenção"
        lRet := .F.
    EndIf
EndIf

If lRet .And. !ExistDir(cDirTemp + cDirEnviad) // \temp\due\nome_maquina\Enviado
    If MakeDir(cDirTemp + cDirEnviad) <> 0
        MsgInfo(STR0017 + ENTER +; //"O sistema não pode criar os diretórios necessários para a transmissão do arquivo."
                cDirTemp + cDirEnviad,STR0002)//###"Atenção"
        lRet := .F.
    EndIf
EndIf

If lRet .And. !ExistDir(cDirTemp + cDirRetorn) // \temp\due\nome_maquina\Retorno
    If MakeDir(cDirTemp + cDirRetorn) <> 0
        MsgInfo(STR0017 + ENTER +; //"O sistema não pode criar os diretórios necessários para a transmissão do arquivo."
                cDirTemp + cDirRetorn,STR0002)//###"Atenção"
        lRet := .F.
    EndIf
EndIf

If lRet .And. !ExistDir(cDirTemp + cDirRetorn + cDirUnzip) // \temp\due\nome_maquina\Retorno\Unzip
    If MakeDir(cDirTemp + cDirRetorn + cDirUnzip) <> 0
        MsgInfo(STR0017 + ENTER +; //"O sistema não pode criar os diretórios necessários para a transmissão do arquivo."
                cDirTemp + cDirRetorn + cDirUnzip,STR0002)//###"Atenção"
        lRet := .F.
    EndIf
EndIf

If lRet .And. !ExistDir(cDirIni)
    If MakeDir(cDirIni) <> 0
        MsgInfo(STR0017 + ENTER +; //"O sistema não pode criar os diretórios necessários para a transmissão do arquivo."
                cDirIni,STR0002)//###"Atenção"
        lRet := .F.
    EndIf
EndIf

If lRet .And. !ExistDir(cSrvGerado)
    If MakeDir(cSrvGerado) <> 0
        MsgInfo(STR0017 + ENTER +; //"O sistema não pode criar os diretórios necessários para a transmissão do arquivo."
                cSrvGerado,STR0002)//###"Atenção"
        lRet := .F.
    EndIf
EndIf

If lRet .And. !ExistDir(cSrvRetorn)
    If MakeDir(cSrvRetorn) <> 0
        MsgInfo(STR0017 + ENTER +; //"O sistema não pode criar os diretórios necessários para a transmissão do arquivo."
                cSrvRetorn,STR0002)//###"Atenção"
        lRet := .F.
    EndIf
EndIf

Return lRet

/*
Função     : EditConfigs()
Parametros : Nenhum
Retorno    : Nenhum
Objetivos  : Edição de configurações do usuario
Autor      : Tiago Henrique Tudisco dos Santos - THTS
Data/Hora  : 22/05/2017
*/
*-----------------------------------------*
Static Function EditConfigs()
*-----------------------------------------*
Local nLin := 40, nCol := 12
Local lRet := .F.
Local bOk := {|| lRet := .T., oDlg:End() }
Local bCancel := {|| oDlg:End() }
Local oDlg
Local cDirJava  := oUserParams:LoadParam("DIRJAVA","","EECDU400")
Local cDirTrans := oUserParams:LoadParam("DIRTEMP","","EECDU400")
Local cPrxUrl   := If(!Empty(oUserParams:LoadParam("PROXYURL","","EECDU400")),oUserParams:LoadParam("PROXYURL"), "")
Local cPrxPrt   := If(!Empty(oUserParams:LoadParam("PROXYPRT","","EECDU400")),oUserParams:LoadParam("PROXYPRT"), "")
Local cPrxUsr   := If(!Empty(oUserParams:LoadParam("PROXYUSR","","EECDU400")),oUserParams:LoadParam("PROXYUSR"), "")
Local cPrxPss   := If(!Empty(oUserParams:LoadParam("PROXYPSS","","EECDU400")),oUserParams:LoadParam("PROXYPSS"), "")

Local bSetFileTra := {|| cDirTrans := cGetFile("",STR0018, 0, cDirTrans,, GETF_OVERWRITEPROMPT+GETF_LOCALHARD+GETF_NETWORKDRIVE+GETF_RETDIRECTORY) }  //"Diretório local para transmissão de arquivos"
Local bSetFileJav := {|| cDirJava  := cGetFile(,STR0019, 0, "\" ,.F., GETF_LOCALHARD,.T.) }  //"Diretório local onde encontra-se o executável 'Java.exe'."


   cPrxUrl := If(Empty(cPrxUrl), Space(100), cPrxUrl)
   cPrxPrt := If(Empty(cPrxPrt), Space(6)  , cPrxPrt)
   cPrxUsr := If(Empty(cPrxUsr), Space(50) , cPrxUsr)
   cPrxPss := If(Empty(cPrxPss), Space(50) , cPrxPss)

   DEFINE MSDIALOG oDlg TITLE STR0020 + cUserName FROM 320,400 TO 820,785 OF oMainWnd PIXEL  //"Configurações para o usuário: "

      @ nLin, 6 To 111, 181 Label STR0021 Of oDlg Pixel  //"Preferências"
      nLin += 10
      @ nLin,nCol Say STR0018 Size 160,08 PIXEL OF oDlg  //"Diretório local para transmissão de arquivos"
      nLin += 10
      @ nLin,nCol MsGet cDirTrans Size 150,08 PIXEL WHEN .F. OF oDlg
      @ nLin,nCol+150 BUTTON "..." ACTION Eval(bSetFileTra) SIZE 10,10 PIXEL OF oDlg

      nLin += 20
      @ nLin,nCol Say STR0019 Size 160,08 PIXEL OF oDlg  //"Diretório local onde encontra-se o executável 'Java.exe'."
      nLin += 10
      @ nLin,nCol MsGet cDirJava Size 150,08 PIXEL WHEN .F. OF oDlg
      @ nLin,nCol+150 BUTTON "..." ACTION Eval(bSetFileJav) SIZE 10,10 PIXEL OF oDlg

      nLin += 25
      @ nLin, 6 To 240, 181 Label STR0022 Of oDlg Pixel  //"Configurações de Proxy"
      nLin += 10
      @ nLin,nCol Say STR0023 Size 160,08 PIXEL OF oDlg  //"URL:"
      nLin += 10
      @ nLin,nCol MsGet cPrxUrl Size 150,08 PIXEL OF oDlg

      nLin += 20
      @ nLin,nCol Say STR0024 Size 160,08 PIXEL OF oDlg  //"Porta:"
      nLin += 10
      @ nLin,nCol MsGet cPrxPrt Size 150,08 PIXEL OF oDlg

      nLin += 20
      @ nLin,nCol Say STR0025 Size 160,08 PIXEL OF oDlg  //"Usuário:"
      nLin += 10
      @ nLin,nCol MsGet cPrxUsr Size 150,08 PIXEL OF oDlg

      nLin += 20
      @ nLin,nCol Say STR0026 Size 160,08 PIXEL OF oDlg  //"Senha:"
      nLin += 10
      @ nLin,nCol MsGet cPrxPss Size 150,08 PIXEL OF oDlg


   ACTIVATE MSDIALOG oDlg On Init EnchoiceBar(oDlg,bOk,bCancel) CENTERED

   If lRet
      cDirTrans := If(!Empty(cDirTrans) .AND. Right(cDirTrans,1) <> "\",cDirTrans+"\",cDirTrans)
      oUserParams:SetParam("DIRTEMP",  If(!Empty(cDirTrans),cDirTrans,GetTempPath(.T.)),"EECDU400")
      oUserParams:SetParam("DIRJAVA" , cDirJava ,"EECDU400")
      oUserParams:SetParam("PROXYURL", If(!Empty(cPrxUrl),cPrxUrl,""),"EECDU400")
      oUserParams:SetParam("PROXYPRT", If(!Empty(cPrxPrt),cPrxPrt,""),"EECDU400")
      oUserParams:SetParam("PROXYUSR", If(!Empty(cPrxUsr),cPrxUsr,""),"EECDU400")
      oUserParams:SetParam("PROXYPSS", If(!Empty(cPrxPss),cPrxPss,""),"EECDU400")

   EndIf

Return lRet


/*
Função     : ExecIntJav()
Parametros : Nenhum
Retorno    : Nenhum
Objetivos  : Executar o integrador Java
Autor      : Tiago Henrique Tudisco dos Santos - THTS
Data/Hora  : 22/05/2017
*/
Static Function ExecIntJav(cFileName,lEnd)
Local lRet   := .T.
Local cMensagem := STR0027 //"Tempo máximo para execução"
Local nSeconds  := 60*60
Local nTimeOut  := Seconds() + nSeconds
Local nHandle   := 0
Local nHour
Local nMinute
Local nSecond

ProcRegua(nSeconds)

Begin Sequence

    nHandle := F_ERROR
    //Tenta abrir o arquivo em modo exclusivo
    While lRet .And. (!File(cFileName) .Or. (nHandle := FOpen(cFileName, FO_EXCLUSIVE)) == F_ERROR)
        // Se o cliente cancelar ou o exceder o tempo
        If lEnd .Or. nTimeOut <= Seconds()
            lRet := .F.
        Else
            nHour   := Int( nSeconds / 3600 )
            nMinute := Int( ( nSeconds - (nHour*3600) ) / 60 )
            nSecond := Int( nSeconds - (nHour*3600) - (nMinute*60) )
            IncProc(cMensagem+" ("+StrZero(nHour,2)+":"+StrZero(nMinute,2)+":"+StrZero(nSecond,2)+")")
            AvDelay(1)
            nSeconds--
        EndIf
    End

    If nHandle != F_ERROR
        FClose( nHandle )
    EndIf
    If File(cFileName)
        FErase(cFileName)
    EndIF
End Sequence

Return lRet

/*
Função     : ProcRetDue()
Parametros : Nenhum
Retorno    : Nenhum
Objetivos  : Processa o arquivo de retorno do integrador DUE
Autor      : Tiago Henrique Tudisco dos Santos - THTS
Data/Hora  : 23/05/2017
*/
Static Function ProcRetDue(cDirRetorn,cProcesso)
Local cTagErro  := "[Errors]"
Local cTagResp  := "[Response]"
Local aIni      := {}
Local aArquivos := {}
Local cMsg      := STR0028 + ENTER + "(" + cProcesso + ".xml)" //"Não foi possível ler o arquivo de retorno da integração!"
Local cProtocDue:=""
Local cDateDue  := ""
Local cNroRuc   := ""
Local nI
Local aXml      := {}
Local cMemo     := ""

//Verifica se o integrador retornou algum erro
aINI := EasyGetINI(cDirRetorn + cProcesso + ".ini", cTagErro, "[",.T.)
If ValType(aINI) == "A" .And. Len(aINI) > 0
    cMsg := STR0029 + ENTER //"Não foi possível efetuar a transmissão do arquivo!"
    cMsg += "(" + cProcesso + ".xml)" + ENTER + ENTER
    For nI := 1 To Len(aINI)
        If At('=',Alltrim(aIni[nI])) > 0
            cMsg += "-" + Right(Alltrim(aIni[nI]) , Len(Alltrim(aIni[nI]) ) - Rat("=", Alltrim(aIni[nI]) )) + ENTER
        EndIf
    Next
    if lFlagdue3
        // grava o xml de retorno na EK0 -- MPG - 28/03/2018
        EECDU100GRV( 3, EEC->EEC_FILIAL ,EEC->EEC_PREEMB, "" , __cUserID , dDataBase, "", cMsg )
    endif
Else
    aINI := EasyGetINI(cDirRetorn + cProcesso + ".ini", cTagResp, "[",.T.)
    aXml := EasyGetINI(cDirRetorn + cProcesso + ".xml", , ,.T.)

    If ValType(aINI) == "A"
       If Len(aINI) > 0
           cMsg := STR0030 + ENTER //"Arquivo transmitido com sucesso!"
           cMsg += "(" + cProcesso + ".xml)" + ENTER + ENTER
           For nI := 1 To Len(aINI)
              If At('=',Alltrim(aIni[nI])) > 0
                 cMsg += Alltrim(aIni[nI]) + ENTER
                 If "DUE" $ Upper(Left(aIni[nI],3))
                    cProtocDue :=  Alltrim(Right(Alltrim(aIni[nI]) , Len(Alltrim(aIni[nI]) ) - Rat("=", Alltrim(aIni[nI]) )))
                 EndIf
                 If "DATE" $ Upper(Left(aIni[nI],4))
                    cDateDue :=  Alltrim(Right(Alltrim(aIni[nI]) , Len(Alltrim(aIni[nI]) ) - Rat("=", Alltrim(aIni[nI]) )))
                 EndIf
                 If "RUC" $ Upper(Left(aIni[nI],3))
                    cNroRuc :=  Alltrim(Right(Alltrim(aIni[nI]) , Len(Alltrim(aIni[nI]) ) - Rat("=", Alltrim(aIni[nI]) )))
                 EndIf
              EndIf
           Next
           //Gravar o numero due no campo EEC_VMINGE
           GrvDueMemo(cProtocDue,cDateDue, cNroRuc)

           if lFlagdue3
                If ValType(aINI) == "A"
                    For nI := 1 to len(aXml)
                        cMemo += aXml[nI] + ENTER
                    next
                endif
               // grava o xml de retorno na EK0 -- MPG - 28/03/2018
               EECDU100GRV( 2, EEC->EEC_FILIAL , EEC->EEC_PREEMB, "" , __cUserID , dDataBase, cMemo , cMsg )
           endif
       EndIf
    Else
       MsgStop("O Integrador não foi executado com sucesso pelo sistema! Verifique com o Administrador do sistema.",STR0002)
    EndIf
EndIf

aDir( cDirRetorn+ "\*.*",aArquivos) //Apaga arquivos de log que foram extraidaos do .zip
For nI := 1 To Len(aArquivos)
    fErase(cDirRetorn + aArquivos[nI])
Next

// ponto de entrada

//Apagar arquivos que faltam
EECVIEW(cMsg,STR0001,STR0031) //"Declaração Única de Exportação"###"Retorno da Integração"

Return

/*
Função     : ProcRetDue()
Parametros : cProtocDue - Numero do protocolo / cDateDue - Data de registro
Retorno    : Nenhum
Objetivos  : Grava retorno no processo - protocolo e data da due
Autor      : Tiago Henrique Tudisco dos Santos - THTS
Aleração   : Wanderson Henrique Reliquias de Souza - WHRS
Data/Hora  : 24/05/2017
*/
Static Function GrvDueMemo(cProtocDue,cDateDue, cNroRuc)

Local nI        := 1
Local cMemo     := EasyMSMM(EEC->EEC_INFGER,AVSX3("EEC_VMINGE",AV_TAMANHO),,,LERMEMO,,,"EEC","EEC_INFGER")
Local nTotLinhas:= MlCount(cMemo)
Local cNewMemo  := ""
Local cLinha

If(AvFlags("DU-E2"))
    EEC->(RecLock("EEC", .F.))
    EEC->EEC_NRODUE := cProtocDue //WHRS TE-5041 542634 - Permitir retificação da DUE
    EEC->EEC_NRORUC := cNroRuc
    If EEC->(FieldPos("EEC_DTDUE")) > 0
        EEC->EEC_DTDUE := CToD(cDateDue)
    EndIf
    EEC->(MsUnlock())
Else
    While nI <= nTotLinhas //Ler as linhas do memo para saber se já existe um protocolo DUE
        cLinha := Alltrim(MemoLine(cMemo,,nI))
        If !("DUE:" $ cLinha)
            cNewMemo += cLinha + ENTER
        EndIf
        nI += 1
    End
    cNewMemo += "DUE: - " + cProtocDue + " - " + cDateDue
    EasyMSMM(EEC->EEC_INFGER,AVSX3("EEC_VMINGE",AV_TAMANHO),,cNewMemo,INCMEMO,,,"EEC","EEC_INFGER")
EndIf

Return

/*
Função     : DU400GetRg()
Parametros : cNf   = Numero da Nota Fiscal de Saida
             cSerie= Série da Nota Fiscal de Saida
Retorno    : aReg
Objetivos  : Retornar recnos dos itens embarcados na Nota de referência
Autor      : Nilson Cesar
Data/Hora  : 25/05/2017
*/
FUNCTION DU400GetRg(cNF,cSerie,cProces,cNumSeq)

Local aRegs := {}
Local cQry  := ""
Default cProces := ""
Default cNumSeq := ""

If Empty(cProces) .And. Empty(cNumSeq)
    cQry += "SELECT R_E_C_N_O_ RECNO"
    cQry += " FROM "+RetSqlName("EE9")
    cQry += " WHERE EE9_NF = '"+cNF+"'"
    cQry += " AND EE9_SERIE = '"+cSerie+"'"
    cQry += " AND D_E_L_E_T_ = ' '"
Else
    cQry += "SELECT R_E_C_N_O_ RECNO"
    cQry += " FROM "+RetSqlName("EK2")
    cQry += " WHERE EK2_FILIAL = '"+xFilial("EK2")+"'"
    cQry += " AND EK2_PROCES= '"+cProces+"'"
    cQry += " AND EK2_NUMSEQ= '"+cNumSeq+"'"
    cQry += " AND EK2_NRNF  = '"+cNF+"'"
    cQry += " AND EK2_SERIE = '"+cSerie+"'"
    cQry += " AND D_E_L_E_T_= ' '"
EndIf

cQry:=ChangeQuery(cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "QryRecs", .F., .T.)

QryRecs->(DBGoTop())
Do While (QryRecs->(!Bof()) .AND. QryRecs->(!Eof()))
   aAdd(aRegs,QryRecs->RECNO)
   QryRecs->(dBSkip())
EndDo

QryRecs->(DbCloseArea())

Return aRegs

/*
Função     : DU400ChkProc()
Parametros : cCase   = String de Identificação da verificação a ser feita
Retorno    : lRet    = Lógico
Objetivos  : Concentrar verificações que definem se o xml da DU-E pode ou não ser gerado.
Autor      : Nilson Cesar
Data/Hora  : 26/05/2017
*/
FUNCTION DU400ChkProc(cCase)
Local lRet := .T.
Local cQry := ""
Local cMsg := ""
Default cCase := ""


If !Empty(cCase)

   Do CASE

      CASE cCase == "ITENS_x_NOTAS"

         cQry += "SELECT *"
         cQry += " FROM "+RetSqlName("EE9")
         cQry += " WHERE EE9_PREEMB = '"+EEC->EEC_PREEMB+"'"
         cQry += " AND EE9_NF = '"+Space(AvSx3("EE9_NF",AV_TAMANHO))+"'"
         If TcSrvType() <> "AS/400"
            cQry += " AND D_E_L_E_T_ = ' '"
         EndIf

         cQry:=ChangeQuery(cQry)
         dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "QryItxNf", .F., .T.)

         QryItxNf->(dbGotop())
         If QryItxNf->(!Eof()) .And. QryItxNf->(!Bof())
            cMsg += STR0037+ENTER
            Do While QryItxNf->(!Eof())
               cMsg += "Item: "+QryItxNf->EE9_COD_I+"| Seq. Embarque: "+QryItxNf->EE9_SEQEMB+ENTER
               QryItxNf->(DbSkip())
            EndDo
            lRet := .F.
         EndIf

         If Type("cMsgCpoDUE") == "C"
            cMsgCpoDUE := cMsg
         EndIf

         QryItxNf->(DbCloseArea())
         cQry := ""

   END CASE

EndIf

Return lRet

/*
Função     : DU400ChgMd()
Parametros : cMoeda
Retorno    : aRet, onde:
                   aRet[1] -> Se conseguiu encontrar a moeda correspondente
                   aRet[2] -> Se conseguiu
Objetivos  : Concentrar verificações que definem se o xml da DU-E pode ou não ser gerado.
Autor      : Nilson Cesar
Data/Hora  : 26/05/2017
*/
Function DU400ChgMd(cMoeda)
Local cMoedaRet := ""
Local aRet      := {}
Default cMoeda  := ""

aRet := {.F.,cMoeda}

If !Empty(cMoeda)

   cMoedaRet :=  Posicione("SYF",1,xfilial("SYF")+Alltrim(cMoeda),"YF_ISO")

   If !empty(cMoedaRet)
      aRet := {.T.,cMoedaRet}
   Else
      aRet := {.F.,cMoeda}
   EndIf

EndIf

REturn aRet

/*
Função     : DU400Relacao(cCampo)
Objetivo   : Inicializador padrão de campo, chamado pelo dicionário SX3
Parâmetros : cCampo
Retorno    : Dado inicial, conforme campo que original a chamada
Autor      : WFS - Wilsimar Fabrício da Silva
Data       : 25/05/2017
*/
Function DU400Relacao(cCampo)
Local xRet
Default cCampo:= ReadVar()

Begin Sequence

   Do Case
      Case cCampo == "EEC_STTDUE"
         //1=Pendente Informações;2=Aguardando Geração;3=Aguardando Transmissão;4=Aguardando Retransmissão;5=Registrada;6=Registro RE/DDE
         xRet:= "1"

    End Case
End Sequence

Return xRet

/*
Função     : DU400GrvStatus()
Objetivo   : Gravação do status de transmissão da DU-E no embarque de exportação
Parâmetros :
Retorno    :
Autor      : WFS - Wilsimar Fabrício da Silva
Data       : 29/05/2017
*/
Function DU400GrvStatus()
   EEC->(RecLock("EEC", .F.))
   EEC->EEC_STTDUE:= DU400Status()
   EEC->(MsUnlock())
Return
/*
Função     : DU400Status()
Objetivo   : Atualização do status de transmissão da DU-E
Parâmetros :
Retorno    : Status corrente
Autor      : WFS - Wilsimar Fabrício da Silva
Data       : 26/05/2017
*/
Function DU400Status()
Local cStatus:= "1"

Begin Sequence

   /* Status: 6-Registro por RE/DDE
      Se ao menos um item tiver RE ou DDE ou se estiver preenchido na capa. */
   If TemDDE_RE()
      cStatus:= "6"

   /* Status: 1-Pendente Informações
      Status do processo, enquanto houver informações obrigatórias para a transmissão sem preenchimento. */
   ElseIf (!EECTemDados() .Or. !EE9TemDados()) .And. Empty(EEC->EEC_DTEMBA)
      cStatus:= "1"

   /* Status: 2-Aguardando Geração */ // MPG - 27/03/2018 
   ElseIf lFlagdue3 .and.  ! xSeekEK0(1, EEC->EEC_FILIAL + EEC->EEC_PREEMB,.T.)
            cStatus:= "2"

   /* Status: 3-Aguardando Transmissão
      Informações obrigatórias preenchidas mas sem numero da DUE. */
   ElseIf (!DueProtocolo() .And. Empty(EEC->EEC_DTEMBA)) .or.  (lFlagdue3 .and. VldSttDUE(EEC->EEC_FILIAL , EEC->EEC_PREEMB)) // !VldDUETrmt(EEC->EEC_FILIAL , EEC->EEC_PREEMB) )
      cStatus:= "3"

   /* Status: 4-Aguardando Retificação
      Reservado para o futuro.
   ElseIf */

   /* Status: 5-Registrada DU-E
      Número da DU-E preenchido */
   ElseIf DueProtocolo()
      cStatus:= "5"

   /* Status: 7-Não registrado
      Caso haja data de embarque e não possua RE/DDE nem DUE. */
   ElseIf !Empty(EEC->EEC_DTEMBA) .And. !DueProtocolo()
      cStatus:= "7"
   EndIf

End Sequence

Return cStatus
/*
Função     : xSeekEK0()
Objetivo   : Busca dados na EK0 e mantem o endereço na memória par uma busca mais rápida nas valições.
Parâmetros :
Retorno    : lógico
Autor      : MPG - Miguel Prado Gontijo
Data       : 03/04/2018
*/
Static Function xSeekEK0(nInd,cSeek,lAprox)
    Local aAreaEK0  := EK0->(getarea())
    Local lRet := .F.
    Default lAprox := .F.
    lRet := EK0->(dbsetorder(nInd),MsSeek(cSeek,lAprox))
    restarea(aAreaEK0)
Return lRet
/*
Função     : EECTemDados()
Objetivo   : Verificar se as informações da tabela EEC, necessárias para a transmissão da DU-E, foram preenchidas
Parâmetros :
Retorno    : lógico
Autor      : WFS - Wilsimar Fabrício da Silva
Data       : 26/05/2017
*/

Static Function EECTemDados()
Local aCamposDUE1:= {}
Local lRet:= .T.
Local nCont
Local cMsg := ""
Local aAreaSYF := SYF->(getArea())
Local aAreaSYA := SYA->(getArea())
Local aAreaSA1 := SA1->(getArea())
SX3->(DbSetOrder(2))

Begin Sequence

   If EEC->EEC_EMFRRC <> "22"
      AAdd(aCamposDUE1, "EEC_RECALF")
      AAdd(aCamposDUE1, "EEC_EMFRRC")
      AAdd(aCamposDUE1, "EEC_URFDSP")
   EndIf
   AAdd(aCamposDUE1, "EEC_ENQCOD")
   AAdd(aCamposDUE1, "EEC_MOEDA")
   AAdd(aCamposDUE1, "EEC_IMPORT")
   AAdd(aCamposDUE1, "EEC_FORN")

   For nCont:= 1 To Len(aCamposDUE1)
      SX3->(DbSeek(aCamposDUE1[nCont]))
      If aCamposDUE1[ncont] == "EEC_MOEDA"
         Chkfile("SYF")
         SYF->(dbSetOrder(1))
         If SYF->(dbSeek(xFilial("SYF") + EEC->EEC_MOEDA)) .And. Empty(SYF->YF_ISO)
            SX3->(DbSeek("YF_ISO"))
            cMsg += "Campo: '"+ SX3->X3_TITULO +"' ("+ SX3->X3_CAMPO +") não informado!"+ENTER
            cMsg += "Verifique o cadastro da moeda informada no processo!"+ENTER
            lRet := .F.
         EndIf
      ElseIf aCamposDUE1[ncont] == "EEC_IMPORT"
         Chkfile("SYA")
         SA1->(dbSetOrder(1))
         SYA->(dbSetOrder(1))
         If SA1->(dbSeek(xFilial("SA1") + EEC->EEC_IMPORT + EEC->EEC_IMLOJA)) .And. SYA->(dbSeek(xfilial("SYA") + SA1->A1_PAIS)) .And. Empty(SYA->YA_PAISDUE)
            SX3->(DbSeek("YA_PAISDUE"))
            cMsg += "Campo: '"+ SX3->X3_TITULO +"' ("+ SX3->X3_CAMPO +") não informado!"+ENTER
            cMsg += "Verifique o cadastro do país do cliente informado no processo!"+ENTER
            lRet := .F.
         EndIf
      ElseIf aCamposDUE1[ncont] == "EEC_FORN"
         If Empty(BuscaCGCFor(EEC->EEC_FORN, EEC->EEC_FOLOJA))
            SX3->(DbSeek("A2_CGC"))
            cMsg += "Campo: '"+ SX3->X3_TITULO +"' ("+ SX3->X3_CAMPO +") não informado!"+ENTER
            cMsg += "Verifique o cadastro do fornecedor/loja informado no processo!"+ENTER
            lRet := .F.
         EndIf
      Else
         If Empty(EEC->&(aCamposDUE1[nCont]))
            cMsg += "Campo: '"+ SX3->X3_TITULO +"' ("+ SX3->X3_CAMPO +") não informado!"+ENTER
            lRet:= .F.
         EndIf
      EndIf
   Next

End Sequence

RestArea(aAreaSYF)
RestArea(aAreaSYA)
RestArea(aAreaSA1)

If Type("cMsgCpoDUE") == "C" .And. !lRet
   cMsgCpoDUE += "[PROCESSO: '"+Alltrim(EEC->EEC_PREEMB)+"']"+ENTER+cMsg
EndIf

Return lRet

/*
Função     : EE9TemDados()
Objetivo   : Verificar se as informações da tabela EE9, necessárias para a transmissão da DU-E, foram preenchidas
Parâmetros :
Retorno    : lógico
Autor      : WFS - Wilsimar Fabrício da Silva
Data       : 26/05/2017
*/
Static Function EE9TemDados()
Local aCamposDUE:= {}
Local aCamposDUE2:= {}
Local lRet:= .T.
Local cQuery:= ""
Local nCont:= 0
Local cMsg := ""
Local aArea := EEM->(GetArea())
SX3->(DbSetOrder(2))

   EEM->(DbSetOrder(1))
   EEM->(dbSeek(xFilial("EEM")+EEC->EEC_PREEMB+AvKey('N',"EEM_TIPOCA")))
   lSemNota := EEM->(Eof())

   AAdd(aCamposDUE, "EE9_POSIPI")
   AAdd(aCamposDUE, "EE9_SEQEMB")
   AAdd(aCamposDUE, "EE9_COD_I")
   //Drawback
   If !Empty(EEC->EEC_ENQCOX) .Or. "8110" $ AllTrim(EEC->EEC_ENQCOD)
      AAdd(aCamposDUE, "EE9_ATOCON")
   EndIf

   aCamposDUE2 := aCamposDUE

   If !lSemNota
      AAdd(aCamposDUE, "EE9_NF")
   EndIf

   cQuery:= MontaQuery("EE9", aCamposDUE, aCamposDUE2, .T.)

   //Filtrar pro processo
   cQuery += " And EE9.EE9_PREEMB = '" + EEC->EEC_PREEMB + "'"

   //Se retornar registro, é porque os campos obrigatórios não foram preenchidos no processo.
   If EasyQryCount(cQuery) > 0
      cMsg += If(lSemNota,STR0040 + ENTER,"")//"Processo para registro antecipado (sem as notas fiscais)"
      cMsg += STR0041 + ENTER // "Existem itens do processo sem informações necessárias para a D.U-E."S
      EasyQry(cQuery,"REGPENDINF")
      REGPENDINF->(DbGotop())
      Do While REGPENDINF->(!Eof())
         cMsg += "Item: "+REGPENDINF->EE9_COD_I+"| " + STR0042 + REGPENDINF->EE9_SEQEMB+"| " + STR0043 +REGPENDINF->EE9_POSIPI+if(!lSemNota,"'| " + STR0044 + "'"+REGPENDINF->EE9_NF+"'","")+ENTER
         REGPENDINF->(DbSkip())
      EndDo
      REGPENDINF->(DbCloseArea())
      lRet:= .F.
   EndIf

If Type("cMsgCpoDUE") == "C" .And. !lRet
   cMsgCpoDUE += "["+STR0045+Alltrim(EEC->EEC_PREEMB)+"]"+ENTER+cMsg//"ITENS DO PROCESSO: "
EndIf

RestArea(aArea)
Return lRet

/*
Função     : MontaQuery()
Objetivo   : Montar uma query com base nos campos de um array
Parâmetros : cAlias - tabela origem da pesquisa
             aCampos - array com os campos para montagem da query
             aWhereCampos - campos adicionais da condição Where
             lVazio - indica se a condição é campos vazios ou campos preenchidos. Default: preenchidos
Observação : Será usado o operador Or na comparação dos campos, na senteça Where
Retorno    : cQuery - string com a query montada
Autor      : WFS - Wilsimar Fabrício da Silva
Data       : 26/05/2017
*/
Static Function MontaQuery(cAlias, aCampos, aWhereCampos, lVazio)
Local cQuery:= "", cSelect:= "", cWhere:= "", cPrefixo:= "", cCond:= ""
Local nCont:= 0
Default aWhereCampos:= {}
Default lVazio:= .F.


   If SubStr(cAlias, 1, 1) <> "S"
      cPrefixo:= cAlias
   Else
      cPrefixo:= SubStr(cAlias, 2, 2)
   EndIf

   cSelect:= "Select "
   For nCont:= 1 To Len(aCampos)

      If nCont > 1
         cSelect += ", "
      EndIf

      cSelect +=  cPrefixo + "." + aCampos[nCont]

   Next

   cSelect += " From " + RetSqlName(cAlias) + " " + cPrefixo

   //Where
   cWhere:= "Where " + cPrefixo + "." + cPrefixo + "_FILIAL = '" + xFilial(cAlias) + "'"
   //Campos deletados
   If TcSrvType() <> "AS/400"
      cWhere += " And " + cPrefixo + ".D_E_L_E_T_ <> '*'"
   EndIf


   If Len(aWhereCampos) > 0

      If lVazio
         cCond:= " = ''"
      Else
         cCond:= " <> ''"
      EndIf

      cWhere += " And ("
      For nCont:= 1 To Len(aWhereCampos)
         If nCont > 1
            cWhere += " Or "
         EndIf

         cWhere +=  cPrefixo + "." + aWhereCampos[nCont] + cCond
      Next
      cWhere += ")"

   EndIf

   cQuery:= ChangeQuery(cSelect + " " + cWhere)

Return cQuery


/*
Função     : TemDDE_RE()
Objetivo   : Retornar se ao menos um item tem RE ou DDE ou se o DDE está preenchido na capa.
Parâmetros :
Retorno    : Lógico
Autor      : WFS - Wilsimar Fabrício da Silva
Data       : 26/05/2017
*/
Static Function TemDDE_RE()
Local lRet:= .F.
Local cQuery:= ""
Local aCampos:= {"EE9_RE", "EE9_NRSD"}

   cQuery:= MontaQuery("EE9", aCampos, aCampos)
   cQuery += " And EE9.EE9_PREEMB = '" + EEC->EEC_PREEMB + "'"

   //Se retornar registro é porque foi registrado no Siscomex
   If EasyQryCount(cQuery) > 0 .Or. !Empty(EXL->EXL_DSE)
      lRet:= .T.
   EndIf

Return lRet

/*
Função     : DU400StDue()
Objetivo   : Retornar para o dicionário X3_CBOX a lista de possíveis status da DUE
Parâmetros :
Retorno    : Lógico
Autor      : WFS - Wilsimar Fabrício da Silva
Data       : 26/05/2017
*/
Function DU400StDue()
Local cBox:= ""
   cBox:= "1=Pendente Informações; 2=Aguardando Geração; 3=Aguardando Transmissão; 4=Aguardando Retificação; 5=Registrada DU-E; 6=Registro por RE/DDE; 7=Não registrado""
Return cBox

/*
Função     : DueProtocolo()
Parametros :
Retorno    : Lógico - .T. se possui número de protocolo da DUE
Objetivos  : Ler as linhas do memo para saber se já existe um protocolo DUE
Autor      : WFS - Wilsimar Fabrício da Silva
Data/Hora  : 26/05/2017
*/
Static Function DueProtocolo()
Local lRet:= .F.
Local cMemo:= ""
Local nLinha:= 1
Local nTotLinhas:= 0
Local cLinha:= ""

If AvFlags("DU-E2")
    //WHRS TE-5041 542634 - Permitir retificação da DUE
    IF !EMPTY(EEC->EEC_NRODUE)
        lRet := .T. 
    ENDIF
ELSE
    DBSelectArea("EEC")
    cMemo:= MSMM(EEC->EEC_INFGER, AvSx3("EEC_VMINGE", AV_TAMANHO),,,LERMEMO)
    nTotLinhas:= MlCount(cMemo)

    While nLinha <= nTotLinhas
        cLinha := Alltrim(MemoLine(cMemo,, nLinha))
        If "DUE:" $ cLinha
            lRet:= .T.
            Exit
        EndIf
        nLinha++
    EndDo
EndIf

Return lRet

/*
Função     : ConfiguracoesWeb()
Parametros : cDirIni   - Diretorio temp da maquina que esta executando a aplicacao
Retorno    : cRet - Nome do arquivo .ini gerado. Caso não gere o arquivo, retorna em branco
Objetivos  : Ler as linhas do memo para saber se já existe um protocolo DUE
Autor      : MCF - Marcos Roberto Ramos Cavini Filho
Data/Hora  : 22/11/2017
*/

Static Function ConfiguracoesWeb(cDirJar)
Local cRet := ""
Local cConfWeb := ""
Local cArqConfWeb
Local cUrlPrd   := "https://portalunico.siscomex.gov.br" //Url para o portal de producao
Local cUrlTst   := "https://val.portalunico.siscomex.gov.br" //Url para o portal de Testes/Homologacao
Local cDirWeb := cDirJar + "ConfiguracoesWeb\"

cConfWeb := "[url-training]"      + ENTER
cConfWeb += "url=" + cUrlTst      + ENTER
cConfWeb += ""                    + ENTER   
cConfWeb += "[url-production]"    + ENTER
cConfWeb += "url=" + cUrlPrd      + ENTER

cArqConfWeb := fCreate(cDirWeb + "WebNavigation-PortalUnico-Enviroment.ini",,,.F.)
If cArqConfWeb != -1
    fWrite(cArqConfWeb,cConfWeb)
    fClose(cArqConfWeb)
    cRet := "WebNavigation-PortalUnico-Enviroment.ini"
EndIf

Return cRet