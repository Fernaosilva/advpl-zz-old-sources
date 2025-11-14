#INCLUDE "Protheus.ch"              
#include "EEC.CH"
#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB CHR(9)+CHR(9)+CHR(9)+CHR(9)
/*
Funcao      : UEPRECALC
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Inclusão de menu (Pré-Cálculo) no ambiente de exportação
Autor       : Diogo Felipe dos Santos
Data/Hora   : 27/11/2009
Revisao     :
Obs.        :
*/
User Function UEPRECALC() 

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd 
Private aMenu    := {}

Begin Sequence
   Set Dele On

   lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do Menu? Esta rotina deve ser utilizada em modo exclusivo! Faça um backup dos arquivos de Menu antes da atualização para eventuais falhas do procedimento!", "Atenção")
   lEmpenho	    := .F.
   lAtuMnu		:= .F.

   Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do Menu"

   Activate Window oMainWnd ;
       On Init If(lHistorico,(Processa({|lEnd| EECProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())

End Sequence
	   
Return

/*
Funcao      : EECProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Diogo Felipe dos Santos
Revisao     :
Obs.        :
*/

Static Function EECProc(lEnd)
Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

Begin Sequence
   ProcRegua(1)
   IncProc("Verificando integridade...")
   If ( lOpen := MyOpenSm0Ex() )

      dbSelectArea("SM0")
	  dbGotop()
	  While !Eof() 
  	     If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		 EndIf			
		 dbSkip()
	  EndDo	
		
	  If lOpen
	     For nI := 1 To Len(aRecnoSM0)
		     SM0->(dbGoto(aRecnoSM0[nI,1]))
			 RpcSetType(2) 
			 RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)  //Abre ambiente em rotinas automáticas
			 nModulo := 29 //SIGAEEC
			 lMsFinalAuto := .F.
			 cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
	  		 ProcRegua(1)
       		 // Atualiza o dicionario de dados.³
			 IncProc("Analisando Menu...")
			 cTexto += EECAtuSX3()
			
/*			 __SetX31Mode(.F.)
			 For nX := 1 To Len(aArqUpd)
			     IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				 If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				 EndIf
				 X31UpdTable(aArqUpd[nx])
				 If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				 EndIf
			 Next nX		*/
			 RpcClearEnv()
			 If !( lOpen := MyOpenSm0Ex() )
				Exit 
			 EndIf 
		 Next nI 
		   
		 If lOpen
			
			cTexto := "Log da atualização "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			
			Define FONT oFont NAME "Mono AS" Size 5,12   //6,15
			Define MsDialog oDlg Title "Atualização Concluída." From 3,0 to 340,417 Pixel

			@ 5,5 Get oMemo  Var cTexto MEMO Size 200,145 Of oDlg Pixel
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont

			Define SButton  From 153,175 Type 1 Action oDlg:End() Enable Of oDlg Pixel //Apaga
			Define SButton  From 153,145 Type 13 Action (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			Activate MsDialog oDlg Center	
		 EndIf 
		
	  EndIf
		
   EndIf 	
End Sequence

Return(.T.)

/*
Funcao      : MyOpenSM0Ex
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Efetua a abertura do SM0 exclusivo
Autor       : Julio de Paula Paz
Data/Hora   : 04/07/2006 - 16:05
Revisao     :
Obs.        :
*/
Static Function MyOpenSM0Ex()

Local lOpen := .F. 
Local nLoop := 0 

Begin Sequence
   For nLoop := 1 To 20
       dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	   If !Empty( Select( "SM0" ) ) 
	      lOpen := .T. 
		  dbSetIndex("SIGAMAT.IND") 
		  Exit	
	   EndIf
	   Sleep( 500 ) 
   Next nLoop 

   If !lOpen
      Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
   EndIf                                 
End Sequence

Return( lOpen ) 

/*
Funcao      : EECAtuSx3
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do Sx3 - Campos
Autor       : Diogo Felipe dos Santos
Data/Hora   : 27/11/2009
Revisao     : JVR - 13/01/10
Obs.        :
*/

Static Function EECAtuSX3()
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
Local nPosDesc := 0, nAtu := 0, cFuncaoMenu := ""//JVR - 14/01/10
Private aModulos := {"sigaeec"}
Private cModulo  := ""
Private cFile    := ""

Begin Sequence
   

   //   Seleciona o Módulo a ser alterado 

   cModulo := aModulos[1] //Exportação
   //cModulo := aModulos[2] //Importação
   //cModulo := aModulos[3] //DrawBack
   //cModulo := aModulos[4] //Financiamento
   //cModulo := aModulos[5] //Contábil
   

    //  Seleciona o arquivo de menu a ser alterado.

   cFile := cModulo + ".xnu"
   

    //  Array com as funcoes que já podem existir no menu, começando da penultima função para a primeira.
    // Será efetuado uma leitura sequencial no Array, de forma que a primeira que existir no menu
    // será utilizada para pesquisa no Menu.
    // A função que será inserida, ficará logo abaixo dessa função base.

   aOpcoes := {"EECAT180"}
   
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
   cFuncao    := "EICTC210"
   cDesGrupo  := "" 
   cDesItem1  := "Pré-calculo"
   cType      := "1"         
   aTabelas   := {"SYE","SWF", "SWI"} 
   cNroModulo := "29"
   

     // Seleciona a Função que será utilizada para pesquisa no Menu.
     // A função que será inserida, ficará logo abaixo dessa função base.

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
   nPosDesc := At(Upper(AllTrim(cDesItem1)),Upper(cBuffer))//JVR - 14/01/10
   
   If nPos == 0 .and. nPosDesc == 0
      nAtu := 1
   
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
         cMenu += ENTER + Space(18)            
      EndIf
      cMenu := cMenu + "<MenuItem Status="+CHR(34)+"Enable"+CHR(34)+">"            +ENTER +;
                Space(24)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(24)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(24)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(24)+"<Function>"+cFuncao+"</Function>"                                 +ENTER +;
                Space(24)+"<Type>"+cType+"</Type>"                                           +ENTER 
                For nI := 1 To Len(aTabelas)
                   cMenu += Space(24)+"<Tables>"+aTabelas[nI]+"</Tables>"+ENTER
                Next
      cMenu +=  Space(24)+"<Access>xxxxxxxxxx</Access>"                                      +ENTER +;
                Space(24)+"<Module>"+cNroModulo+"</Module>"                    +ENTER +;
                Space(18)+"</MenuItem>"                                                      +ENTER    
   
      If !Empty(cDesGrupo)
         cMenu += Space(14)+"</Menu>"                                                        +ENTER + Space(14)
      Else
         cMenu += Space(14)
      EndIf
   
   ElseIf nPosDesc <> 0//JVR - 14/01/10
   
      nAtu := 2
      nPos1 := At(Upper("<Function>") ,Substr(Upper(cBuffer),nPosDesc,nSize)) + Len("<Function>") - 2
      nPos2 := At(Upper("</Function>"),Substr(Upper(cBuffer),nPosDesc,nSize)) -1
      cMenu := cFuncao

      cFuncaoMenu := Substr(cBuffer, nPosDesc+nPos1+1, At(Upper("</Function>"),Substr(Upper(cBuffer),nPosDesc+nPos1,nSize))-2 )
      
      If cFuncaoMenu == cFuncao
         nAtu := 0
      EndIf
   Else
      nAtu := 0
   EndIf

   If nAtu <> 0//JVR - 14/01/10
      hFile2 := FCreate(cFile,0)
      //Renomeia o menu antigo
      FRename(cFile,"MENU_OLD.XNU")   

      If nAtu == 1
         cBuffer := Substr(cBuffer,1,nPos-2) + cMenu + Substr(cBuffer,nPos-1,nSize)
         Fwrite(hFile2,cBuffer,Len(cBuffer))  
      ElseIf nAtu == 2
         cBuffer := Substr(cBuffer,1,nPosDesc+nPos1) + cMenu + Substr(cBuffer,nPosDesc+nPos2,nSize)
         Fwrite(hFile2,cBuffer,Len(cBuffer))  
      EndIf
   
      fClose(hFile2)      
      cRet := "O menu do módulo SigaEEC (Atualizações/Tabelas/Pré-calculo) foi atualizado." + ENTER      
   Else
      cRet := "Não foi necessário atualizar o menu módulo SigaEEC." + ENTER
   EndIf

End Sequence

Return cRet
