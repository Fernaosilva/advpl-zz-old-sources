/*
Funcao      : UI081016
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação do Parâmetro MV_AVG0193
Autor       : Nilson César
Data/Hora   : 15/04/2010 - 09:33 hrs
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI081016(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI081016(o)}},;
                       {EIC,{|o|UATUMENU(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Tratamento das L.I`s de retorno da Suframa"
   oUpd:cDescricao := "Este Update implementa a criação do parâmetro MV_AVG0193 para definir o diretório de onde serão lidos os arquivos (txt) de retorno da Suframa, referente as L.I`s enviadas a mesma. Com o novo tratamento, é possível efetuar a leitura do arquivo txt, onde o sistema encontra e efetua a gravação dos números de Licença de Importação do arquivo da Suframa para os Pedidos de Licença de Importação (P.L.i`s) do Easy Import Control."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI081016(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*

   
   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //           "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                      ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
   o:TableStruct("SX6",{"X6_FILIAL"       ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                     ,"X6_DESC1"  ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME" })
           Aadd(o:aSX6,{ "  "             ,"MV_AVG0193" ,"C"       ,"Define o diretório dos arquivos de retorno da" ,"Define o diretório dos arquivos de retorno da" ,"Define o diretório dos arquivos de retorno da"  ,"SUFRAMA"  ,"SUFRAMA"    ,"SUFRAMA"    ,""          ,""           ,""           ,"\Pli\"      ,""           ,""           ,"S"         ,"N"      })
   
   
Return NIL


*--------------------------*
Static Function UATUMENU(o) 
*--------------------------*

Local hFile, hFile2
Local cBuffer    := ""
Local nSize      := 0
Local nInc 
Local cLine      := ""
Local aMenu      := {}
Local nLidos     := 0
Local cMenu      := ""
Local lAtu       := .F.

Begin Sequence

   cRet  := ""
   cModulo := "sigaeic" //Importação

   //Seleciona o arquivo de menu a ser alterado.
   cFile := cModulo + ".xnu"
   hFile := fOpen(cFile,FO_READWRITE)

   IF fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      lRet := .F.
      Break
   Endif

   //Verifica o Tamaqnho total do arquivo
   nSize := fSeek(hFile,0,2)

   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)      
   ProcRegua(nSize)
   //carrega o arquivo.
   Do While nLidos < nSize
      IncProc("Carregando arquivo: " + Alltrim(cFile))
      nLidos += o:LerLinha(hFile,@cLine,nSize)
      IF Empty(cLine)
         Loop
      Endif
      aAdd(aMenu,Alltrim(cLine)) 
   EndDo
   
   //Fecha arquivo
   FClose(hFile)
   
   If aScan(aMenu,{|e| Upper('<Title lang="pt">L.i. Easy-suframa</Title>') $ Upper(StrTran(e,CHR(9),""))}) == 0
      nPos := aScan(aMenu,{|e| Upper('<Title lang="pt">L.i. Easy-siscomex</Title>') $ Upper(StrTran(e,CHR(9),""))})-1
      nPosFim   := aScan(aMenu,{|e| Upper('</MenuItem>') $ Upper(StrTran(e,CHR(9),""))},nPos+1)
      
      cNovaOpcao := '			<MenuItem Status="Enable">'+Chr(13)+Chr(10)+;
                    '				<Title lang="pt">L.i. Easy-suframa</Title>'+Chr(13)+Chr(10)+;
                    '				<Title lang="es">L.i. Easy-suframa</Title>'+Chr(13)+Chr(10)+;
                    '				<Title lang="en">L.i. Easy-suframa</Title>'+Chr(13)+Chr(10)+;
                    '				<Function>EICLIRSU</Function>'+Chr(13)+Chr(10)+;
                    '				<Type>1</Type>'+Chr(13)+Chr(10)+;
                    '				<Access>xxxxxxxxxx</Access>'+Chr(13)+Chr(10)+;
                    '				<Module>17</Module>'+Chr(13)+Chr(10)+;
                    '				<Owner>0</Owner>'+Chr(13)+Chr(10)+;
                    '			</MenuItem>'+Chr(13)+Chr(10)
      
      aAdd(aMenu,NIL)
      aIns(aMenu,nPosFim+1)
      aMenu[nPosFim+1] := cNovaOpcao      
      
      lAtu := .T.
   EndIf
  
   If !lAtu
      Break
   EndIf
   
   //Renomeia o menu antigo
   FRename(cFile, cModulo + "_OLD.XNU")

   hFile2 := FCreate(cFile,0)
   ProcRegua(len(aMenu))
   For nInc := 1 to Len(aMenu)
      IncProc("Atualizando Menu" + AllTrim(cModulo) + "... ")      
      cBuffer += aMenu[nInc] + ENTER
   Next    

   Fwrite(hFile2,cBuffer,Len(cBuffer))  
   fClose(hFile2)         
End Sequence

If lAtu
   cRet := "Menu do módulo " + AllTrim(cModulo) + " atualizado." + ENTER
EndIf

nOpc := 1
PerguntAtu(nOpc)

Return cRet