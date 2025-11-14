#INCLUDE "Average.ch"
                                                                                                                                              

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB CHR(9)+CHR(9)+CHR(9)+CHR(9)
#define TA2 CHR(9)+CHR(9)+CHR(9)

/*
Funcao      : UI082071
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Inclusão do Relatório de Nacionalizações no meno do EIC e atualização do SXB (consulta usada neste relatório)
Autor       : Ivo Santana Santos
Data/Hora   : 12/07/10
Revisao     : 
Obs.        :
*/

User Function UI082071()

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd

Begin Sequence
   Set Dele On

   lHistorico	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo."+;
                            "Faça um backup dos dicionários e da Base de Dados antes da atualização.",;
                            "Atenção")
   lEmpenho		:= .F.
   lAtuMnu		:= .F.

   Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do Dicionário"

   Activate Window oMainWnd ;
       On Init If(lHistorico,(Processa({|lEnd| UPDProc(@lEnd)},;
                                         "Processando",;
                                         "Aguarde , Processando Preparação dos Arquivos",;
                                         .F.) , Final("Atualização efetuada.")),;
                                         oMainWnd:End())
End Sequence

Return

/*
Funcao      : UPDProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Rodrigo Mendes Diaz
Data/Hora   : 27/04/07
Revisao     :
Obs.        :
*/
Static Function UPDProc(lEnd)  

Local cTexto := '' , cFile :="", cMask := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno := 0  , nI    := 0, nX    := 0, aRecnoSM0 := {}
Local lOpen  := .F., i     := 0
    

Local aChamados := { {17, {|| AtuMenuEIC() }},;
                     {17, {|| AtuSXB()     }} }                      
                              
Private NL := CHR(13) + CHR(10)

Begin Sequence

   ProcRegua(1)
   
   IncProc("Verificando integridade dos dicionários...")
   
   If ( lOpen := MyOpenSm0Ex() )

      dbSelectArea("SM0")
	  dbGotop()
	  While !Eof() 
  	     If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		 EndIf			
		 dbSkip()
	  EndDo	
		
	  If lOpen
	     For nI := 1 To Len(aRecnoSM0)
		     SM0->(dbGoto(aRecnoSM0[nI,1]))
			 RpcSetType(2) 
			 RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)  //Abre ambiente em rotinas automáticas
			 lMsFinalAuto := .F.
			 cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
	  		 
	  		 /* Neste ponto o sistema disparará as funções
	  		    contidas no array aChamados para cada 
	  		    módulo. */
	  		 
	  		 For i := 1 To Len(aChamados)
  	  		    nModulo := aChamados[i,1]
  	  		    ProcRegua(1)
			    IncProc("Analisando Dicionario de Dados...")
			    cTexto += EVAL( aChamados[i,2] )
			 Next

			 __SetX31Mode(.F.)
			 For nX := 1 To Len(aArqUpd)
			     IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				 If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				 EndIf
				 X31UpdTable(aArqUpd[nx])
				 If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+;
					      aArqUpd[nx] +;
					      ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2) 
					      
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				 EndIf
			 Next nX
			 
     		 RpcClearEnv()
			 If !( lOpen := MyOpenSm0Ex() )
				Exit 
			 EndIf 
		 Next nI 
		 	 
		 If lOpen
			
			cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			
			Define FONT oFont NAME "Mono AS" Size 5,12   //6,15
			Define MsDialog oDlg Title "Atualizacao concluida." From 3,0 to 340,417 Pixel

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
Autor       : Johann Wilfried Josefy
Data/Hora   : 09/01/2007 - 17:20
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
      Aviso( "Atencao", "Nao foi possível a abertura da tabela de empresas de forma exclusiva.", { "Ok" }, 2 )
   EndIf                                 
End Sequence

Return(lOpen) 



*---------------------------*
Static Function AtuMenuEIC()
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
   
   
   cModulo := "sigaeic" //Importação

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
    
   //Verifica o Tamaqnho total do arquivo
   nSize := fSeek(hFile,0,2)
   
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)      
   
   Do While nLidos < nSize
      
      nLidos += LerLinha(hFile,@cLine,nSize)
    
      //cLine := StrTran(cLine,CHR(9),"")
      
      //cLine := StrTran(cLine,CHR(13),"")

      IF Empty(cLine)
         Loop
      Endif
      
      aAdd(aMenu,Alltrim(cLine)) 
   EndDo
   
   //Fecha arquivo
   FClose(hFile)
   
   //*** Rel. de Nacionalizações - Após a opção "Rel. Saldo Armazem" do menu "Entreposto"
   aNewMenu := {}
   AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,TAB + '<Title lang="pt">Rel. de Nacionalizações</Title>')
   AAdd(aNewMenu,TAB + '<Title lang="es">Inf Nacionalización</Title>')
   AAdd(aNewMenu,TAB + '<Title lang="en">List Nationalization</Title>')
   AAdd(aNewMenu,TAB + '<Function>EICDA151</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   AAdd(aNewMenu,TAB + '<Tables>SW2</Tables>')
   AAdd(aNewMenu,TAB + '<Tables>SW3</Tables>')
   AAdd(aNewMenu,TAB + '<Tables>SW5</Tables>')
   AAdd(aNewMenu,TAB + '<Tables>SW6</Tables>')
   AAdd(aNewMenu,TAB + '<Tables>SW7</Tables>')
   AAdd(aNewMenu,TAB + '<Tables>SB1</Tables>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>29</Module>')
   AAdd(aNewMenu,TAB + '<Owner>0</Owner>')   
   AAdd(aNewMenu,TA2+'</MenuItem>')

   AddMenu(@aMenu,"<Function>EICDA151</Function>","<Function>EICDA150</Function>",aNewMenu,@cRet,"Rel. de Nacionalizações")
   
   //***
  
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
   cRet := "Menu do módulo sigaeic atualizado." + ENTER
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

   If aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == Upper(cFunction)}) == 0
      nPos := aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == Upper(cFuncApos)})
      If nPos > 0
         While nPos <= Len(aMenu) .And. !("</MENUITEM>" $ Upper(aMenu[nPos]))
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
   EndIf

End Sequence

Return 

*========================*
 Static Function AtuSXB()
*========================*
Local cTexto := ''
Local aConsulta := {}
Local i

//Estrutura =>  XB_ALIAS   XB_TIPO  XB_SEQ   XB_COLUNA      XB_DESCRI            XB_DESCSPA           XB_DESCENG               XB_CONTEM 
aConsulta := {{  "SW2DA" ,   "1"  ,  "01"  ,    "DB"   , "Purchase Orders" ,  "Purchase Orders" ,  "Purchase Orders" ,           "SW2"           },;
              {  "SW2DA" ,   "2"  ,  "01"  ,    "01"   ,    "No. da DA"    ,     "No. da DA"    ,     "No. da DA"    ,            ""             },;
              {  "SW2DA" ,   "2"  ,  "02"  ,    "04"   ,      "Data"       ,       "Data"       ,       "Data"       ,            ""             },;
              {  "SW2DA" ,   "2"  ,  "03"  ,    "02"   ,   "Fornecedor"    ,    "Fornecedor"    ,    "Fornecedor"    ,            ""             },;
              {  "SW2DA" ,   "4"  ,  "01"  ,    "01"   ,    "No. da DA"    ,     "No. da DA"    ,     "No. da DA"    ,        "W2_HAWB_DA"       },;
              {  "SW2DA" ,   "4"  ,  "01"  ,    "02"   ,      "Data"       ,       "Data"       ,       "Data"       ,         "W2_PO_DT"        },;
              {  "SW2DA" ,   "4"  ,  "01"  ,    "03"   ,   "Fornecedor"    ,    "Fornecedor"    ,    "Fornecedor"    ,         "W2_FORN"         },;
              {  "SW2DA" ,   "4"  ,  "01"  ,    "04"   ,    "Proforma"     ,     "Proforma"     ,     "Proforma"     ,         "W2_NR_PRO"       },;
              {  "SW2DA" ,   "4"  ,  "02"  ,    "05"   ,      "Data"       ,       "Data"       ,       "Data"       ,         "W2_PO_DT"        },;
              {  "SW2DA" ,   "4"  ,  "02"  ,    "06"   ,    "No. da DA"    ,     "No. da DA"    ,     "No. da DA"    ,        "W2_HAWB_DA"       },;
              {  "SW2DA" ,   "4"  ,  "02"  ,    "07"   ,   "Fornecedor"    ,    "Fornecedor"    ,    "Fornecedor"    ,         "W2_FORN"         },;
              {  "SW2DA" ,   "4"  ,  "02"  ,    "08"   ,    "Proforma"     ,     "Proforma"     ,     "Proforma"     ,        "W2_NR_PRO"        },;
              {  "SW2DA" ,   "4"  ,  "03"  ,    "09"   ,   "Fornecedor"    ,    "Fornecedor"    ,    "Fornecedor"    ,         "W2_FORN"         },;
              {  "SW2DA" ,   "4"  ,  "03"  ,    "10"   ,    "No. da DA"    ,     "No. da DA"    ,     "No. da DA"    ,        "W2_HAWB_DA"       },;
              {  "SW2DA" ,   "4"  ,  "03"  ,    "11"   ,      "Data"       ,       "Data"       ,       "Data"       ,        "W2_PO_DT"         },;
              {  "SW2DA" ,   "4"  ,  "03"  ,    "12"   ,    "Proforma"     ,     "Proforma"     ,     "Proforma"     ,        "W2_NR_PRO"        },;
              {  "SW2DA" ,   "5"  ,  "01"  ,     ""    ,        ""         ,         ""         ,         ""         ,       "SW2->W2_HAWB_DA"   },;
              {  "SW2DA" ,   "6"  ,  "01"  ,     ""    ,        ""         ,         ""         ,         ""         , "!EMPTY(SW2->W2_HAWB_DA)" }}

SXB->(dbSetOrder(1))
IF SXB->(DBSEEK("SW2DA"))
   Return cTexto
Else
   
   For i := 1 To Len(aConsulta)
      RECLOCK("SXB", .T.)
         SXB->XB_ALIAS   := aConsulta[i,1]
         SXB->XB_TIPO    := aConsulta[i,2]
         SXB->XB_SEQ     := aConsulta[i,3]
         SXB->XB_COLUNA  := aConsulta[i,4]
         SXB->XB_DESCRI  := aConsulta[i,5]
         SXB->XB_DESCSPA := aConsulta[i,6]
         SXB->XB_DESCENG := aConsulta[i,7]
         SXB->XB_CONTEM  := aConsulta[i,8]           
      SXB->(MSUNLOCK())
   EndFor
   cTexto += "Consulta padrao SW2DA foi adicionada ao dicionário SXB." + ENTER
ENDIF

Return cTexto
