#INCLUDE "Average.ch"

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB CHR(9)+CHR(9)+CHR(9)+CHR(9)
#define TA2 CHR(9)+CHR(9)+CHR(9) 
#define TA1 CHR(9)+CHR(9)


/*
Funcao      : UDTUWRV3
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Ajustes no menu Drawback
Autor       : Marcos Roberto Ramos Cavini Filho - MCF
Data/Hora   : 08/04/2016 :: 09:15
*/
*--------------------------*
User Function UDTUWRV3(o)
*--------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EDC,{|o|UDTUWRV3(o)}} }
   oUpd:cTitulo     := 'Ajustes Menu Easy Drawback Control'
   oUpd:cDescricao  := 'Este update consiste na criação do Menu "Itens Comprados" que permite acesso as rotinas Devolução (EDCBA401), Sinistro (EDCBA402), Nacionalização (EDCBA403) e Destruição (EDCBA404). '
                  
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-----------------------------*
Static Function UDTUWRV3(o)
*-----------------------------*
  
  AtuMenuEDC()
    
  //Estrutura padrao:        MODULO    ,FUNÇÃO      ,CAMINHO                                              ,FUNÇÃO SUPERIOR , TITULO PORT.     ,TITULO ESP.       ,TITULO ENG.        ,TIPO ,TABELAS , ACCESS      ,OWNER
  o:DelTableData('MENU'   ,{'SIGAEDC','EDCBA402'    ,{"Atualizações","Embarque Export.","Sinistro"}       ,'EDCBA402'      ,{'Sinistro'       ,'Siniestro'       ,'Claim' }          ,'1'  ,{}	   ,'xxxxxxxxxx'  ,'0'})
  o:DelTableData('MENU'   ,{'SIGAEDC','EDCBA403'    ,{"Atualizações","Embarque Export.","Nacionalização"} ,'EDCBA403'      ,{'Nacionalização' ,'Nacionalizacion' ,'Nationalization'} ,'1'  ,{}		,'xxxxxxxxxx' ,'0'})
  o:DelTableData('MENU'   ,{'SIGAEDC','EDCBA404'    ,{"Atualizações","Embarque Export.","Destruição"}     ,'EDCBA404'      ,{'Destruição'     ,'Destruccion'     ,'Destruction'}     ,'1'  ,{}      ,'xxxxxxxxxx' ,'0'})
  
  o:TableData('MENU'   ,{'SIGAEDC','EDCBA401'    ,{"Atualizações","Itens Comprados"} ,'EDCBA401'      ,{'Devolução'      ,'Devolucion'      ,'Return'}          ,'1'  ,{}	   ,'xxxxxxxxxx'  ,'0'})
  o:TableData('MENU'   ,{'SIGAEDC','EDCBA402'    ,{"Atualizações","Itens Comprados"} ,'EDCBA402'      ,{'Sinistro'       ,'Siniestro'       ,'Claim'}           ,'1'  ,{}	   ,'xxxxxxxxxx'  ,'0'})
  o:TableData('MENU'   ,{'SIGAEDC','EDCBA404'    ,{"Atualizações","Itens Comprados"} ,'EDCBA404'      ,{'Destruição'     ,'Destruccion'     ,'Destruction'}     ,'1'  ,{}      ,'xxxxxxxxxx' ,'0'})
  o:TableData('MENU'   ,{'SIGAEDC','EDCBA403'    ,{"Atualizações","Itens Comprados"} ,'EDCBA403'      ,{'Nacionalização' ,'Nacionalizacion' ,'Nationalization'} ,'1'  ,{}	   ,'xxxxxxxxxx'  ,'0'})
    
Return NIL

*---------------------------*
Static Function AtuMenuEDC()
*---------------------------*
Local hFile, hFile2
Local cBuffer    := ""
Local nSize      := 0
Local nInc 
Local cLine      := ""
Local aMenu      := {}
Local nLidos     := 0
Local cRet       := ""
Local aNewMenu      := ""

Private cModulo  := ""
Private cFile    := ""

Begin Sequence
   
   
   cModulo := "sigaedc" //Drawback

   /*
      Seleciona o arquivo de menu a ser alterado.
   */   
   cFile := cModulo + ".xnu"

   hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
   
   IF fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      lRet := .F.
      Break
   Endif
    
   //Verifica o Tamanho total do arquivo
   nSize := fSeek(hFile,0,2)
   
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)      
   
   Do While nLidos < nSize
      
      nLidos += LerLinha(hFile,@cLine,nSize)
    
      IF Empty(cLine)
         Loop
      Endif
      
      aAdd(aMenu,Alltrim(cLine)) 
   EndDo
   
   //Fecha arquivo
   FClose(hFile)

   aNewMenu := {}
   /******    Menu Principal    ******/
   AAdd(aNewMenu,TA1+'<Menu Status="Enable">')
   AAdd(aNewMenu,TA2+'<Title lang="pt">Itens Comprados</Title>')
   AAdd(aNewMenu,TA2+'<Title lang="es">Itens Comprados</Title>') 
   AAdd(aNewMenu,TA2+'<Title lang="en">Itens Comprados</Title>')
   AAdd(aNewMenu,TA1+'</Menu>')

   AddMenu(@aMenu,"<Function>EDCBA404</Function>","<Function>EECAE100</Function>",aNewMenu,@cRet,"Itens Comprados")
   
   hFile2 := FCreate(cFile,0)
      
   //Renomeia o menu antigo
   FRename(cFile, cModulo + "_OLD.XNU")

   For nInc := 1 to Len(aMenu)
      cBuffer += aMenu[nInc] + ENTER
   Next    

   Fwrite(hFile2,cBuffer,Len(cBuffer))  

   fClose(hFile2)         
End Sequence

If Empty(cRet)
   cRet := "Menu do módulo sigaedc atualizado." + ENTER
EndIf

Return cRet

*----------------------------------------*
Static Function LerLinha(hFile,cVar,nSize)
*----------------------------------------*
Local cBuffer := ""
Local cAux    := ""

Local nBytes  := BLOCK_READ
Local nEndLine:= 0
Local nPos    := 0

Begin Sequence
   
   While (nEndLine := At(CRLF,cAux)) == 0 .And. (nPos:=fSeek(hFile,0,1))<nSize
      IF nBytes > (nSize-nPos)
         nBytes := (nSize-nPos)
      Endif
      cBuffer := Space(nBytes)
      fRead(hFile,@cBuffer,nBytes)
      cAux += cBuffer
   Enddo
   
   IF nPos < nSize
      nVolta := (Len(cAux)+1) - nEndLine
      nVolta -= 2
      fSeek(hFile,-nVolta,1)
      cVar := Substr(cAux,1,nEndLine-1)
   ELSE
      cVar := cAux
   ENDIF
   
End Sequence

Return Len(cVar)+2 // +2 por causa do CRLF

*=====================================================================*
Static Function AddMenu(aMenu,cFunction,cFuncApos,aNewMenu,cRet,cDescr)
*=====================================================================*
Local nPos, i

Begin Sequence

   nPos := aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == Upper(cFuncApos)})
   If nPos > 0
      While nPos <= Len(aMenu) .And. !("</MENU>" $ Upper(aMenu[nPos]))
         ++nPos
      EndDo
      For i := 1 To Len(aNewMenu)
         aAdd(aMenu, Nil)
         aIns(aMenu, nPos+i)
         aMenu[nPos+i] := aNewMenu[i]
      Next
   Else
      cRet += "Erro na inclusão da opção '"+AllTrim(cDescr)+"': "
      cRet += "A opção '"+cFuncApos+"' não foi encontrada no menu " + ENTER
   EndIf
   
End Sequence

Return 