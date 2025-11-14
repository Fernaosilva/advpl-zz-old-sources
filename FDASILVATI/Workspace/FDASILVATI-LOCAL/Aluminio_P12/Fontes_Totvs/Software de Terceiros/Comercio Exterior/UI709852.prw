#INCLUDE "Protheus.ch"
/*
Funcao      : UI709852
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualização da tabela SX1	
Autor       : Bruno Henrique R. Fonsatte 
Data/Hora   : 29/09/2008 09:00
Revisao     : 
Obs.        :
*/
User Function UI709852() 

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd 

Begin Sequence
   Set Dele On

   lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
   lEmpenho	:= .F.
   lAtuMnu		:= .F.

   Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do Dicionário"

   Activate Window oMainWnd ;
       On Init If(lHistorico,(Processa({|lEnd| EECProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())

End Sequence
	   
Return

/*
Funcao      : EECProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Johann Wilfried Josefy
Revisao     :
Obs.        :
*/

Static Function EECProc(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

Begin Sequence
   ProcRegua(1)
   IncProc("Verificando integridade dos dicionários....")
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
			 IncProc("Analisando Dicionario de Dados...")
			 cTexto += EECAtuSX1()
			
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
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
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
Funcao      : EECAtuSX1
Parametros  : Nenhum
Retorno     : cText
Objetivos   : Função de processamento da gravação do SX1
Autor       : Bruno Henrique R. Fonsatte
Data/Hora   : 26/09/08 15:00
Revisao     :
Obs.        :
*/

Static Function EECAtuSX1()

Local lSX1 := .F.
Local cTexto := ""
Local i := 0
Local j := 0

// - Estrutua da variavel
Local aSX1Estrut := {"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC",;
					"X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_DEF03","X1_DEFSPA3","X1_DEFENG3",;
					"X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_F3","X1_PYME"}
// - Conteudo dos campos
Local aSX1 := {}    

aAdd(aSX1,{"EIR600    ",;                             //X1_GRUPO
		   "01",;                                     //X1_ORDEM
    	   "?Tipo de Consulta ?",;                    //X1_PERGUNT
		   "",;							              //X1_PERSPA
		   "Search Type ?",;						  //X1_PERENG
		   "mv_ch1",;								  //X1_VARIAVL
		   "N",;                                      //X1_TIPO
		   1,;                                        //X1_TAMANHO
		   0,;                                        //X1_DECIMAL
		   4,;                                        //X1_PRESEL
		   "C",;                                      //X1_GSC
		   'TR600VALID("TIPO")',;                     //X1_VALID
		   "mv_par01",;                               //X1_VAR01
		   "Nao Pagos",;                              //X1_DEF01
		   "No Pagados",;                             //X1_DEFSPA1
		   "Unpaid",;                                 //X1_DEFENG1
		   "Invoices a Pag.",;                        //X1_DEF02
		   "Invoices a Pag.",;                        //X1_DEFSPA2
		   "Payable Invs.",;                          //X1_DEFENG2
		   "Invoices p/Forn",;                        //X1_DEF03
		   "Invoices p/Prov",;                        //X1_DEFSPA3
		   "Supp's Invs",;                            //X1_DEFENG3
		   "Invoices Pagas",;                         //X1_DEF04
		   "Invoices Pagad.",;                        //X1_DEFSPA4
		   "Paid Invoices",;                          //X1_DEFENG4
		   "",;                                       //X1_F3
		   "N"})                                      //X1_PYME
		   
		   
aAdd(aSX1,{"EIR600    ",;                             //X1_GRUPO
		   "02",;                                     //X1_ORDEM
    	   "Codigo do Fornecedor ?",;                 //X1_PERGUNT
		   "Codigo del Provedor ?",;	              //X1_PERSPA
		   "Supplier´s Code ?",;					  //X1_PERENG
		   "mv_ch2",;								  //X1_VARIAVL
		   "C",;                                      //X1_TIPO
		   6,;                                        //X1_TAMANHO
		   0,;                                        //X1_DECIMAL
		   0,;                                        //X1_PRESEL
		   "G",;                                      //X1_GSC
		   'TR600VALID("FORN")',;                     //X1_VALID
		   "mv_par02",;                               //X1_VAR01
		   "",;			                              //X1_DEF01
		   "",;			                              //X1_DEFSPA1
		   "",;                                 	  //X1_DEFENG1
		   "",;                        				  //X1_DEF02
		   "",;                       				  //X1_DEFSPA2
		   "",;                          			  //X1_DEFENG2
		   "",;                        				  //X1_DEF03
		   "",;                        				  //X1_DEFSPA3
		   "",;                            			  //X1_DEFENG3
		   "",;                         			  //X1_DEF04
		   "",;                        				  //X1_DEFSPA4
		   "",;                         			  //X1_DEFENG4
		   "SA2",;									  //X1_F3
		   "N"})                                      //X1_PYME		                     
		   

aAdd(aSX1,{"EIR600    ",;                             //X1_GRUPO
		   "03",;                                     //X1_ORDEM
    	   "Data Inicial ?",;                 		  //X1_PERGUNT
		   "De Fecha ?",;	             			  //X1_PERSPA
		   "Initial Date ?",;  						  //X1_PERENG
		   "mv_ch3",;								  //X1_VARIAVL
		   "D",;                                      //X1_TIPO
		   8,;                                        //X1_TAMANHO
		   0,;                                        //X1_DECIMAL
		   0,;                                        //X1_PRESEL
		   "G",;                                      //X1_GSC
		   'TR600VALID("FORN")',;                     //X1_VALID
		   "mv_par03",;                               //X1_VAR01
		   "",;			                              //X1_DEF01
		   "",;			                              //X1_DEFSPA1
		   "",;                                 	  //X1_DEFENG1
		   "",;                        				  //X1_DEF02
		   "",;                        				  //X1_DEFSPA2
		   "",;                          			  //X1_DEFENG2
		   "",;                        				  //X1_DEF03
		   "",;                        				  //X1_DEFSPA3
		   "",;                            			  //X1_DEFENG3
		   "",;                         			  //X1_DEF04
		   "",;                        				  //X1_DEFSPA4
		   "",;                          			  //X1_DEFENG4
		   "",;									 	  //X1_F3
		   "N"})                                      //X1_PYME	
                                                               

aAdd(aSX1,{"EIR600    ",;                             //X1_GRUPO
		   "04",;                                     //X1_ORDEM
    	   "Data Final ?",;                 		  //X1_PERGUNT
		   "A Fecha ?",;	             			  //X1_PERSPA
		   "Final Date ?",;  						  //X1_PERENG
		   "mv_ch4",;								  //X1_VARIAVL
		   "D",;                                      //X1_TIPO
		   8,;                                        //X1_TAMANHO
		   0,;                                        //X1_DECIMAL
		   0,;                                        //X1_PRESEL
		   "G",;                                      //X1_GSC
		   'TR600VALID("DATAS")',;                    //X1_VALID
		   "mv_par04",;                               //X1_VAR01
		   "",;			                              //X1_DEF01
		   "",;			                              //X1_DEFSPA1
		   "",;                                 	  //X1_DEFENG1
		   "",;                        				  //X1_DEF02
		   "",;                        				  //X1_DEFSPA2
		   "",;                          			  //X1_DEFENG2
		   "",;                        				  //X1_DEF03
		   "",;                       				  //X1_DEFSPA3
		   "",;                             		  //X1_DEFENG3
		   "",;                         			  //X1_DEF04
		   "",;                        				  //X1_DEFSPA4
		   "",;                          			  //X1_DEFENG4
		   "",;									 	  //X1_F3
		   "N"})                                      //X1_PYME	
                

aAdd(aSX1,{"EIR600    ",;                             //X1_GRUPO
		   "05",;                                     //X1_ORDEM
    	   "Tipo de Registro ?",;              		  //X1_PERGUNT
		   "Tipo de Registro ?",;	             	  //X1_PERSPA
		   "Record Type ?",;  						  //X1_PERENG
		   "mv_ch5",;								  //X1_VARIAVL
		   "C",;                                      //X1_TIPO
		   10,;                                        //X1_TAMANHO
		   0,;                                        //X1_DECIMAL
		   0,;                                        //X1_PRESEL
		   "G",;                                      //X1_GSC
		   "",;					                      //X1_VALID
		   "mv_par05",;                               //X1_VAR01
		   "",;			                              //X1_DEF01
		   "",;			                              //X1_DEFSPA1
		   "",;                                 	  //X1_DEFENG1
		   "",;                        				  //X1_DEF02
		   "",;                        				  //X1_DEFSPA2
		   "",;                          			  //X1_DEFENG2
		   "",;                        				  //X1_DEF03
		   "",;                       				  //X1_DEFSPA3
		   "",;                             		  //X1_DEFENG3
		   "",;                         			  //X1_DEF04
		   "",;                        				  //X1_DEFSPA4
		   "",;                          			  //X1_DEFENG4
		   "APE",;									  //X1_F3
		   "N"})                                      //X1_PYME	
               
 
aAdd(aSX1,{"EIR600    ",;                             //X1_GRUPO
		   "06",;                                     //X1_ORDEM
    	   "Tipo ?",;                 		 		  //X1_PERGUNT
		   "Tipo ?",;	    	         			  //X1_PERSPA
		   "Type ?",;  						  		  //X1_PERENG
		   "MV_CH6",;								  //X1_VARIAVL
		   "N",;                                      //X1_TIPO
		   1,;                                        //X1_TAMANHO
		   0,;                                        //X1_DECIMAL
		   1,;                                        //X1_PRESEL
		   "C",;                                      //X1_GSC
		   "",;                  					  //X1_VALID
		   "mv_par06",;                               //X1_VAR01
		   "Analitico",;                              //X1_DEF01
		   "Analitico",;	                          //X1_DEFSPA1
		   "Detailed",;                               //X1_DEFENG1
		   "Sintetico",;                        	  //X1_DEF02
		   "Sintetico",;                        	  //X1_DEFSPA2
		   "Summarized",;                          	  //X1_DEFENG2
		   "",;                        				  //X1_DEF03
		   "",;                       				  //X1_DEFSPA3
		   "",;                             		  //X1_DEFENG3
		   "",;                         			  //X1_DEF04
		   "",;                        				  //X1_DEFSPA4
		   "",;                          			  //X1_DEFENG4
		   "",;									 	  //X1_F3
		   "N"})                                      //X1_PYME	
		                         
		   
aAdd(aSX1,{"EIR600    ",;                             //X1_GRUPO
		   "07",;                                     //X1_ORDEM
    	   "Pagamento ?",;                 		 	  //X1_PERGUNT
		   "Pago ?",;	    	         			  //X1_PERSPA
		   "Payment ?",;  						  	  //X1_PERENG
		   "MV_CH7",;								  //X1_VARIAVL
		   "N",;                                      //X1_TIPO
		   1,;                                        //X1_TAMANHO
		   0,;                                        //X1_DECIMAL
		   3,;                                        //X1_PRESEL
		   "C",;                                      //X1_GSC
		   "",;                  					  //X1_VALID
		   "mv_par07",;                               //X1_VAR01
		   "1 - Antes DI",;                           //X1_DEF01
		   "1 - Antes DI",;	                          //X1_DEFSPA1
		   "1 - Before DI",;                          //X1_DEFENG1
		   "2 - Depois DI",;                          //X1_DEF02
		   "2 - Despues DI",;                         //X1_DEFSPA2
		   "2 - After DI",;                           //X1_DEFENG2
		   "3 - Ambos",;                        	  //X1_DEF03
		   "3 - Ambos",;                       		  //X1_DEFSPA3
		   "3 - Both",;                               //X1_DEFENG3
		   "",;                         			  //X1_DEF04
		   "",;                        				  //X1_DEFSPA4
		   "",;                          			  //X1_DEFENG4
		   "",;									 	  //X1_F3
		   "N"})                                      //X1_PYME			   
		   
		      
   
ProcRegua(Len(aSX1))

DbSelectArea("SX1")
SX1->(DbSetOrder(1))

For i:= 1 To Len(aSX1)                 	
   If !DbSeek(aSX1[i,1]+aSX1[i,2])
      lSX1 := .T.
      RecLock("SX1",.T.)
      For j:=1 To Len(aSX1[i])
         If FieldPos(aSX1Estrut[j])>0 .And. aSX1[i,j] != Nil
            FieldPut(FieldPos(aSX1Estrut[j]),aSX1[i,j])
         EndIf
      Next j
      SX1->(MsUnlock())
      IncProc("Atualizando Dicionario 'Pergunte'.")   
   EndIf   
Next i

If lSX1
   cTexto += 'Foram atualizados os campos no SX1' + CHR(10) + CHR(13)//NL 
Else
   cTexto += 'Update já aplicado neste ambiente' + CHR(10) + CHR(13)//NL
EndIf 


Return cTexto                 
                        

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