#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"

/*
Programa    : UI078159
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Correção nas tabelas SX3 (campo "W4_DESCONT" na aba errada) e SX7 (correção do gatilho no campo "W4_REG_TRI")
Autor       : Ivo Santana Santos
Data/Hora   : 10/02/2010
Revisao     :
Obs.        :
*/
*----------------------*
User Function UI078159()
*----------------------*
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd

Begin Sequence
   Set Dele On

   lHistorico	:= MsgYesNo("Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo."+;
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
Autor       : Robson Sanches
Data/Hora   : 04/07/07
Revisao     :
Obs.        :
*/
Static Function UPDProc(lEnd)  

Local cTexto := '' , cFile :="", cMask := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno := 0  , nI    := 0, nX    := 0, aRecnoSM0 := {}
Local lOpen  := .F., i     := 0
    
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
	  		 
  		      nModulo := 17  // SIGAEIC
  		    //nModulo := 29  // SIGAEEC
  		    //nModulo := 30  // SIGAEFF
  		    //nModulo := 31  // SIGAECO
  		    //nModulo := 50  // SIGAEDC
  		    ProcRegua(1)
            IncProc("Analisando Dicionario de Dados...")
    	    cTexto += AtuSX3eX7()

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
             UIniPad()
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

/*
Funcao      : AtuSX3eX7
Parametros  : Nenhum
Retorno     : cTexto - Variável que guardará o log da atualização
Objetivos   : Correção nas tabelas SX3 (campo "W4_DESCONT" na aba errada) e SX7 (correção do gatilho no campo "W4_REG_TRI")
Autor       : Ivo Santana Santos
Data/Hora   : 10/02/2010
Revisao     :
Obs.        :
*/

*------------------------*
Static Function AtuSX3eX7()
*------------------------*
Local cTexto  := ""

Begin Sequence                  
   
   DbSelectArea("SX3") 
   SX3->(DbSetOrder(2))     

   If SX3->(DbSeek(Avkey("W4_DESCONT","X3_CAMPO")))
      If SX3->X3_FOLDER != "3"
         RecLock("SX3",.F.)
            SX3->X3_FOLDER := "3"
            cTexto += ("Campo X3_FOLDER da linha de registro com o campo X3_CAMPO preenchido com 'W4_DESCONT' foi alterado para '3'." + ENTER)      
         SX3->(MsUnlock())   
      EndIf
   Else
      cTexto += ("Campo desconto não existe, verifique no seu SX3 se o X3_CAMPO = W4_DESCONT está deletado.")
   EndIf
   
        
   DbSelectArea("SX7")
   SX7->(DbSetOrder(1))     
    
   If SX7->(DbSeek(Avkey("W4_REG_TRI","X7_CAMPO")+Avkey("001","X7_SEQUENC")))
      If SX7->X7_TIPO != "P"
         RecLock("SX7",.F.)
            SX7->X7_TIPO := "P"
            cTexto += ("Campo X7_TIPO da linha de registro com o campo X7_CAMPO preenchido com 'W4_REG_TRI' foi alterado para 'P'." + ENTER)      
         SX7->(MsUnlock())   
      EndIf
   Else
      cTexto += ("Gatilho para o campo Desc. Regime não existe, verifique no seu SX7 se X7_CAMPO = W4_REG_TRI está deletado.")
   EndIf
   
      
   If Empty(cTexto)
      cTexto := "Campos ja atualizados, nenhuma alteração foi necessária."
   EndIf
      
End Sequence

Return cTexto
