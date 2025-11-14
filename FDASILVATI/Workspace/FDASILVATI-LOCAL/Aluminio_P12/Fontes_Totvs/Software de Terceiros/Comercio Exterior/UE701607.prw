#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"

/*
Funcao      : UE701607
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Criar a Consulta Genérica EECNF.
Autor       : Eduardo C. Romanini
Data/Hora   : 27/02/08
*/

User Function UE701607()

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
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Rodrigo Mendes Diaz
Data/Hora   : 27/04/07
*/
Static Function UPDProc(lEnd)

Local cTexto := "" , cFile :="", cMask := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno := 0  , nI    := 0, nX    := 0, aRecnoSM0 := {}
Local lOpen  := .F., i     := 0


Local aChamados := { {29, {|| AtuSXB()}}}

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

*---------------------*
Static Function AtuSXB()
*---------------------*
Local cAlias         := ""
Local cTexto         := ""

Local aSXBEstrut     := {}
Local aSXB           := {}

Local lSXB           := .F.

Local i              := 0
Local j              := 0

Begin Sequence

   //Consulta Padrão.
   aSXBEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}


   aAdd(aSXB,{"EECNF",;           //XB_ALIAS                       
              "1",;               //XB_TIPO                   
              "01",;              //XB_SEQ
              "DB",;              //XB_COLUNA                  
              "NF do Embarque",;  //XB_DESCRI                                       
              "NF do Embarque",;  //XB_DESCSPA                                       
              "NF do Embarque",;  //XB_DESCENG                                     
              "EEM"})             //XB_CONTEM                            

   aAdd(aSXB,{"EECNF",;                 //XB_ALIAS                       
              "2",;                     //XB_TIPO                   
              "01",;                    //XB_SEQ
              "01",;                    //XB_COLUNA                  
              "Embarque + Tipo Cada",;  //XB_DESCRI                                       
              "Embarque + Tipo Regi",;  //XB_DESCSPA                                       
              "Shipment + Register",;   //XB_DESCENG                                     
              ""})                      //XB_CONTEM                            

   aAdd(aSXB,{"EECNF",;                 //XB_ALIAS                       
              "4",;                     //XB_TIPO                   
              "01",;                    //XB_SEQ
              "01",;                    //XB_COLUNA                  
              "Nota Fiscal",;           //XB_DESCRI                                       
              "Factura",;               //XB_DESCSPA                                       
              "Invoice",;               //XB_DESCENG                                     
              "EEM_NRNF"})              //XB_CONTEM                            

   aAdd(aSXB,{"EECNF",;                 //XB_ALIAS                       
              "4",;                     //XB_TIPO                   
              "01",;                    //XB_SEQ
              "02",;                    //XB_COLUNA                  
              "Serie",;                 //XB_DESCRI                                       
              "Serie",;                 //XB_DESCSPA                                       
              "Series",;                //XB_DESCENG                                     
              "EEM_SERIE"})             //XB_CONTEM                            

   aAdd(aSXB,{"EECNF",;                 //XB_ALIAS                       
              "4",;                     //XB_TIPO                   
              "01",;                    //XB_SEQ
              "03",;                    //XB_COLUNA                  
              "Data da N.F.",;          //XB_DESCRI                                       
              "Fecha Fact.",;           //XB_DESCSPA                                       
              "Invoice Date",;          //XB_DESCENG                                     
              "EEM_DTNF"})              //XB_CONTEM                            

   aAdd(aSXB,{"EECNF",;                 //XB_ALIAS                       
              "5",;                     //XB_TIPO                   
              "01",;                    //XB_SEQ
              "",;                      //XB_COLUNA                  
              "",;                      //XB_DESCRI                                       
              "",;                      //XB_DESCSPA                                       
              "",;                      //XB_DESCENG                                     
              "EEM->EEM_NRNF"})         //XB_CONTEM                            

   aAdd(aSXB,{"EECNF",;                             //XB_ALIAS                       
              "6",;                                 //XB_TIPO                   
              "01",;                                //XB_SEQ
              "",;                                  //XB_COLUNA                  
              "",;                                  //XB_DESCRI                                       
              "",;                                  //XB_DESCSPA                                       
              "",;                                  //XB_DESCENG                                     
              "EEM->EEM_PREEMB == M->EEC_PREEMB"})  //XB_CONTEM                            
   
   //////////////////////////////////////////
   //Inicio da Gravação de Consultas Padrão//
   //////////////////////////////////////////
   cAlias := ""

   ProcRegua(Len(aSXB))

   DbSelectArea("SXB")
   SXB->(DbSetOrder(1))

   For i:= 1 To Len(aSXB)
      If !dbSeek(IncSpace(aSXB[i,1],6,.F.)+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
         If !(aSXB[i,1]$cAlias)
            lSXB	:= .T.
            cAlias  += aSXB[i,1]+"/"
         EndIf
         RecLock("SXB",.T.)
		 For j:=1 To Len(aSXB[i])
            If FieldPos(aSXBEstrut[j])>0 .And. aSXB[i,j] != NIL
               FieldPut(FieldPos(aSXBEstrut[j]),aSXB[i,j])
            EndIf
         Next j
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...")
      Endif
   Next i

   If lSXB
      cTexto += "Foram incluídos gatilhos para os campos: " + cAlias + CHR(13) + CHR(10)
   EndIf

End Sequence

Return cTexto