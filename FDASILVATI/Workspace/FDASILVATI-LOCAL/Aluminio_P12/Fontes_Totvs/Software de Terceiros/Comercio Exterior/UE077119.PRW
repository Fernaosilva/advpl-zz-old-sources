# Include "Average.ch"
# Include "Fileio.ch"

/*
Funcao      : UE077119()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Retornar campos de usuário para campos padrão
Autor       : HFD
Data/Hora   : 19.fev.2009
Revisao     :
Obs.        :
*/
User Function UE077119()
Local lExecuta
Local oFont, oMemo, oDlg, oProcess
Private oMainWnd, cFileLog
Private lMsFinalAuto := .F.  //usada pela função RpcSetEnv
Private __cInterNet := Nil   //uso interno

Begin Sequence
   lExecuta := MsgYesNo("Deseja efetuar a atualização do dicionário de dados? Esta rotina deve ser utilizada em modo exclusivo." +;
                        ENTER + "Faça um backup do dicionário de dados antes de executar esta rotina, para eventuais falhas de " +;
                        "atualização.", "Atenção")
   If lExecuta
      Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do dicionário de dados"
         oProcess := MsNewProcess():New({|| UpdEmpresas(oProcess) }, "Aguarde...", "Executando atualização", .F.)
      Activate Window oMainWnd ;
          On Init (oProcess:Activate(), Final("Atualização executada."), oMainWnd:End())
   Else
      Final("A atualização não foi executada.")
   EndIf
End Sequence

Return Nil

/*
Funcao      : UpdEmpresas(oProcess)
Parametros  : oProcess
Retorno     : Nenhum
Objetivos   : Aplicar a atualização em todas as empresas
Autor       : 
Data/Hora   : 
*/

Static Function UpdEmpresas(oProcess)
Local cLog := ""
Local cMask:= "Arquivos Texto (*.TXT) |*.txt|" //usada pela função MemoWrite
Local nEmpresa
Private aSM0 := {}

Begin Sequence
   
   //armazenando o conteúdo da tabela SM0 (empresas) no array
   If OpenSm0Ex()
	  SM0->(DbGoTop())
	  While SM0->(!Eof())
  	     If aScan(aSM0, {|x| x[2] == SM0->M0_CODIGO }) == 0
			aAdd(aSM0, SM0->({Recno(), M0_CODIGO}))
		 EndIf
		 SM0->(DbSkip())
	  EndDo
	  
	  oProcess:SetRegua1(Len(aSM0) + 1)
   
      For nEmpresa := 1 To Len(aSM0)
         oProcess:IncRegua1("Atualizando a empresa " + aSM0[nEmpresa,2])
         SM0->(DbGoTo(aSM0[nEmpresa,1]))
         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)//Simula abertura do ambiente na empresa/filial informada
         nModulo := 29
         cLog += "Atualizações para a Empresa " + aSM0[nEmpresa,2] + ENTER
         //chamando as funções AtuSX3 e AtuSX7
         If Len(cLog) == Len(cLog += AtuSX3(oProcess))
            cLog += "Não há atualização para a Empresa" + aSM0[nEmpresa,2] + ENTER
         EndIf

         cLog += ENTER

         RpcClearEnv()
         If !OpenSm0Ex()
            Break
         EndIf
      Next

      cLog := "Log da atualização " + ENTER + cLog
      cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG",cLog)
   
      Define FONT oFont NAME "Mono AS" Size 5,12   //6,15
      Define MsDialog oDlg Title "Atualização concluída." From 3,0 to 340,417 Pixel
      
      @ 5,5 Get oMemo  Var cLog MEMO Size 200,145 Of oDlg Pixel
      oMemo:bRClicked := {||AllwaysTrue()}
      oMemo:oFont:=oFont
   
      Define SButton  From 153,175 Type 1 Action oDlg:End() Enable Of oDlg Pixel //Apaga
      Define SButton  From 153,145 Type 13 Action (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cLog))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
   
      Activate MsDialog oDlg Center	
   EndIf

End Sequence

Return

/*
Funcao      : OpenSM0Ex
Parametros  : 
Retorno     : lOpen
Objetivos   : Abertura da tabela SM0 (SigaMat)
Autor       : 
Data/Hora   : 
*/

Static Function OpenSM0Ex()
Local lOpen := .F.
Local nLoop := 0 
   
   If !(lOpen := Select("SM0") > 0)
      For nLoop := 1 To 20
          DbUseArea(.T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	     If Select("SM0") > 0
            lOpen := .T.
            DbSetIndex("SIGAMAT.IND")
		    DbSelectArea("SM0")
		    Exit
         EndIf
         Sleep(500)
      Next nLoop
      If !lOpen
         Aviso("Atenção", "Não foi possível a abertura da tabela de empresas de forma exclusiva.", {"Sair"}, 2)
         Final("A atualização não foi executada.")
      EndIf
   EndIf

Return lOpen

/*
Funcao      : AtuSX3()
Parametros  : 
Retorno     : cTexto - Log com as atualizações realizadas
Objetivos   : Transformar campos de usuário para campos padrão
Autor       : HFD
Data/Hora   : 06.mar.2009
Revisao     :
Obs.        :
*/

Static Function AtuSX3(oProcess)
   Local cTexto   := ""
   Local cX2Chave := "EX5"
   Local cFstKey  := "EX5_FILIAL+EX5_COD_I+EX5_PAIS+DTOS(EX5_DTINI)"
   Local cTbProd  := "PRO"
   Local cX3Campo := "EX6_COD_I"

   oProcess:SetRegua2(2)

   SX2->(DbSetOrder(1))

   oProcess:IncRegua2("Atualizando os campos do dicionário de dados.")

   if SX2->(DbSeek(cX2Chave))
      RecLock("SX2", .F.)
      SX2->X2_UNICO := cFstKey
      cTexto += "Atualização de SX2 realizada com sucesso." + ENTER
   Else
      cTexto += "Não foram necessária alterações em SX2 ." + ENTER
   EndIf
   
   
   SX3->(DbSetOrder(2))
   
   if SX3->(DbSeek(cX3Campo))
      RecLock("SX3", .F.)
      SX3->X3_F3 := cTbProd
      cTexto += "Atualização de SX3 realizada com sucesso." + ENTER
   Else
      cTexto += "Não foram necessária alterações em SX3 ." + ENTER
   EndIf


   cTexto += MENUEEC()

Return cTexto


/*
Funcao            : MENUEEC()
Parametros        : Nenhum
Retorno           : Nil
Objetivos         : Inclui novas opções no Menu (Integracao Fiscal)
Autor             : HFD
Data/Hora         : 06.mar.2009
Obs.              :
*/
*------------------------*
Static Function MENUEEC()
*------------------------*
Local hFile, hFile2
Local cBuffer    := "", cBase := ""
Local nSize      := 0
Local cFuncao    := ""
Local cDesGrupo  := "" 
Local cDesItem1  := ""
Local cType      := ""
Local cNroModulo := ""
Local aTabelas, nI 
Local aOpcoes  
Local nPos, nPos1, nPos2, cMenu:=""
Local cRet := ""
Private aModulos := {"sigaeec","sigaeic","sigaedc","sigaeff","sigaeco"}
Private cModulo  := ""
Private cFile    := ""

Begin Sequence
   
   /*
      Seleciona o Módulo a ser alterado 
   */
   cModulo := aModulos[1] //Exportação
   //cModulo := aModulos[2] //Importação
   //cModulo := aModulos[3] //DrawBack
   //cModulo := aModulos[4] //Financiamento
   //cModulo := aModulos[5] //Contábil
   
   /*
      Seleciona o arquivo de menu a ser alterado.
   */   
   cFile := cModulo + ".xnu"
   
   /* 
      Array com as funcoes que já podem exitir no menu, começando da penultima função para a primeira.
      Será efetuado uma leitura sequencial no Array, de forma que a primeira que existir no menu
      será utilizada para pesquisa no Menu.
      A função que será inserida, ficará logo abaixo dessa função base.
   */
   aOpcoes := SelFuncao()
   
   If Empty(aOpcoes)
      MsgInfo("Nenhuma Função Base foi selecionada. O Menu não poderá ser atualizado.","Atenção")
      lRet := .F.
      Break
   EndIf  
   
   hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
   
   IF fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      lRet := .F.
      Break
   Endif
    
   //Verifica o Tamaqnho total do arquivo
   nSize := fSeek(hFile,0,2)
   
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)      
   
   cBuffer  := Space(nSize) // Aloca buffer
   FRead(hFile,@cBuffer,nSize) // Efetua leitura
   
   //Fecha arquivo
   FClose(hFile)
   
   
   //Inicializa as Variaveis que serão utilizadas na alteração do Menu.
   cFuncao    := "EECTP101"
   cDesGrupo  := "" 
   cDesItem1  := "Reajuste de Preços"
   cType      := "1"         
   aTabelas   := {}
   cNroModulo := NroModulo()
   
   /*
      Seleciona a Função que será utilizada para pesquisa no Menu.
      A função que será inserida, ficará logo abaixo dessa função base.
   */
   If ValType(aOpcoes) == "A"
       For nI := 1 To Len(aOpcoes)
           If At(AllTrim(aOpcoes[nI]),Upper(cBuffer)) == 0
              Loop
           Else    
              cBase := aOpcoes[nI]
              Exit
           EndIf
       Next
   Else
      cBase := aOpcoes   
   EndIf
   
   //Verifica se a função que será incluída não existe no menu.
   nPos := At(AllTrim(cFuncao),Upper(cBuffer))
   
   If nPos == 0
      
      hFile2 := FCreate(cFile,0)
      
      //Renomeia o menu antigo
      FRename(cFile,"MENUEEC_OLD.XNU")
   
      nPos1 := At(Alltrim(cBase),Upper(cBuffer))
      If !Empty(cDesGrupo) 
         nPos2 := At("<MENU STATUS",Substr(Upper(cBuffer),nPos1,nSize))
      Else   
         nPos2 := At("</MENUITEM>",Substr(Upper(cBuffer),nPos1,nSize)) + 11
      EndIf
      nPos := nPos1 + nPos2

      If !Empty(cDesGrupo)
         cMenu := "<Menu Status="+CHR(34)+"Enable"+CHR(34)+">"                                 +ENTER +;
                  Space(24)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER +;
                  Space(24)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER +;
                  Space(24)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER + Space(24) 
      Else
         cMenu += ENTER + Space(60)            
      EndIf
      cMenu := cMenu + "<MenuItem Status="+CHR(34)+"Enable"+CHR(34)+">"            +ENTER +;
                Space(80)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(80)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(80)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(80)+"<Function>"+cFuncao+"</Function>"                                 +ENTER +;
                Space(80)+"<Type>"+cType+"</Type>"                                           +ENTER 
                For nI := 1 To Len(aTabelas)
                   cMenu += Space(80)+"<Tables>"+aTabelas[nI]+"</Tables>"+ENTER
                Next
      cMenu +=  Space(80)+"<Access>xxxxxxxxxx</Access>"                                      +ENTER +;
                Space(80)+"<Module>"+cNroModulo+"</Module>"                                  +ENTER +;
                Space(60)+"</MenuItem>"                                                    //+ENTER   
   
      If !Empty(cDesGrupo)
         cMenu += Space(16)+"</Menu>"                                                        +ENTER + Space(16)
      Else
         cMenu += Space(16)
      EndIf
      
      cBuffer := Substr(cBuffer,1,nPos-2) + cMenu + Substr(cBuffer,nPos-1,nSize)

      Fwrite(hFile2,cBuffer,Len(cBuffer))  
   
      cRet := "O menu do módulo SigaEEC foi atualizado." + ENTER
   
   Else
   
      cRet := "Não foi necessário atualizar o menu módulo SigaEEC." + ENTER
   
   EndIf
   
   fClose(hFile2)      
   
End Sequence

Return cRet  

/*
Funcao            : SelFuncao(cDados)
Parametros        : cDados = Endereço de algum campo que receberá as informações.
Retorno           : Nil
Objetivos         : Seleciona a Função já existente no menu, onde o a Função que será incluída 
                    ficará posicionada abaixo. 
Autor             : Alessandro Rodrigues
Data/Hora         : 09/12/2006
Autor Rotina Base : Eduardo C. Romanini
Obs.              :
*/                    
*-------------------------------------*
Static Function SelFuncao(cDados)
*-------------------------------------*
Local cRet := ""

Begin Sequence   
   
   Do Case
      Case cModulo == aModulos[1] //Exportação
           cRet := {"EECTP100"}
                    
      Case cModulo == aModulos[2] //Importação
           cRet  := ""

      Case cModulo == aModulos[3] //Drawback
           cRet  := ""

      Case cModulo == aModulos[4] //Financiamento
           cRet  := ""
                
      Case cModulo == aModulos[5] //Contábil 
           cRet  := ""
  
   End Case

End Sequence

Return cRet

/*
Funcao     : NroModulo()
Parametros : Nenhum
Retorno    : Nil
Objetivos  : Seleciona o Número do Módulo.
Autor      : Julio de Paula Paz
Data/Hora  : 14/12/2006
Autor Rotina Base: Eduardo C. Romanini
Obs.       :
*/          
*-------------------------*
Static Function NroModulo()
*-------------------------*
Local cNro := ""                          

Do Case
      Case cModulo == aModulos[1] //Exportação
           cNro  := "29"

      Case cModulo == aModulos[2] //Importação
           cNro  := "17"

      Case cModulo == aModulos[3] //Drawback
           cNro  := "50"

      Case cModulo == aModulos[4] //Financiamento
           cNro  := "30"
     
      Case cModulo == aModulos[5] //Contábil 
           cNro  := "31"
  
   End Case

Return cNro