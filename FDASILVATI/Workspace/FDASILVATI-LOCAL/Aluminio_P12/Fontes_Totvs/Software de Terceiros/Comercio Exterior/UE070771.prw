#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"

/*
Funcao      : UE070771
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualizar ambiente para utilização de fluxo alternativo de integração SigaEEC X SigaFat.
Autor       : Eduardo C. Romanini
Data/Hora   : 06/06/08
*/

User Function UE070771()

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


Local aChamados := { {29, {|| AtuDic()}}}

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

*----------------------*
Static Function AtuDic()
*----------------------*
//Campos
Local aSX3           := {}
Local aSX3Estrut     := {}
Local lSX3           := .F.

//Parâmetros
Local aSX6           := {}
Local aSX6Estrut     := {}
Local lSX6           := .F.

Local cReserv        := ""
Local cUsado         := ""

Local cAlias         := ""
Local cTexto         := ""

Local aHelpPor       := {}
Local aHelpSpa       := {}
Local aHelpEng       := {}

Local aSoluPor       := {}
Local aSoluSpa       := {}
Local aSoluEng       := {}

Local nI             := 0
Local i              := 0
Local j              := 0

Begin Sequence
   
   //Campos
   aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
                  "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                  "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
                  "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"}

   //Parâmetros
   aSX6Estrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
                  "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   
   //Utiliza o X3_RESERV e X3_USADO de campos padrão.
   DbSelectArea("SX3") 
   SX3->(DbSetOrder(2))     
   
   //Não Obrigatorio
   If SX3->(MsSeek("EEC_PEDREF"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
		    cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf
   
   /////////////////////////////////////////////////////////
   //Dados para inclusão de novos campos no dicionário SX3//
   /////////////////////////////////////////////////////////
   Aadd(aSX3,{"EEC",;	                    //Arquivo
              "J1",;			            //Ordem
              "EEC_PEDFAT",;	            //Campo    
			  "C",;	                        //Tipo
		      6,; 	                        //Tamanho
			  0,;                           //Decimal
			  "Ped. de Venda",;             //Titulo
			  "Ped. de Venda",;	            //Titulo SPA
			  "Ped. de Venda",;	            //Titulo ENG
			  "Numero do Pedido SigaFAT",;  //Descricao
			  "Numero do Pedido SigaFAT",;  //Descricao SPA
			  "Numero do Pedido SigaFAT",;  //Descricao ENG
			  "@X",;					    //Picture
			  ""  ,;   	                    //Valid
			  cUsado,;				    	//Usado
			  "" ,;			               	//Relacao
			  "" ,;						    //F3
			  1 ,;					        //NIVEL
			  cReserv,;		    	        //RESERV
			  "" ,;						    //CHECK
			  "" ,;						    //TRIGGER
			  "S",;					        //PROPRI
			  "N",;					        //BROWSE
			  "V",;					        //VISUAL
			  "R",;				         	//CONTEXT
			  "" ,;					        //OBRIGAT
			  "" ,;						    //VLDUSER
			  "" ,;		                    //CBOX
			  "" ,;	                      	//CBOX SPA
			  "" ,;		                    //CBOX ENG
			  "" ,;						    //PICTVAR
			  "" ,;		                   	//WHEN
			  "" ,;					     	//INIBRW
			  "" ,;						    //SXG
			  "1",;				        	//FOLDER			
			  "N"})					        //PYME


   Aadd(aSX3,{"EE9",;	                    //Arquivo
              "A2",;			            //Ordem
              "EE9_FATIT",; 	            //Campo    
			  "C",;	                        //Tipo
		      2,; 	                        //Tamanho
			  0,;                           //Decimal
			  "Item do PV",;                //Titulo
			  "Item do PV",;	            //Titulo SPA
			  "Item do PV",;	            //Titulo ENG
			  "Item do Pedido de Venda",;   //Descricao
			  "Item do Pedido de Venda",;   //Descricao SPA
			  "Item do Pedido de Venda",;   //Descricao ENG
			  "",;   					    //Picture
			  ""  ,;   	                    //Valid
			  cUsado,;				    	//Usado
			  "" ,;			               	//Relacao
			  "" ,;						    //F3
			  1 ,;					        //NIVEL
			  cReserv,;		    	        //RESERV
			  "" ,;						    //CHECK
			  "" ,;						    //TRIGGER
			  "S",;					        //PROPRI
			  "N",;					        //BROWSE
			  "V",;					        //VISUAL
			  "R",;				         	//CONTEXT
			  "" ,;					        //OBRIGAT
			  "" ,;						    //VLDUSER
			  "" ,;		                    //CBOX
			  "" ,;	                      	//CBOX SPA
			  "" ,;		                    //CBOX ENG
			  "" ,;						    //PICTVAR
			  "" ,;		                   	//WHEN
			  "" ,;					     	//INIBRW
			  "" ,;						    //SXG
			  "" ,;				        	//FOLDER			
			  "N"})					        //PYME
   

   //Criacao de novo parâmetro no dicionário SX6
   aAdd(aSX6,{Space(2),; 			//Filial
	         "MV_AVG0141",;  	    //Variavel
    		 "L",;			    	//Tipo
		     "Habilita o novo fluxo de integração entre o",;
		     "",;
        	 "",;
		     "SigaEEC e o SigaFAT.",;
		     "",;
		     "",;
		     "",;
		     "",;
		     "",;
		     "F",; //Valor Padrão
	 	     "F",;
		     "F",;
		     "S",;
		     "N"})
   
   ////////////////////////////////
   //Inicio da Gravação de Campos//
   ////////////////////////////////
   cAlias := ""   
   
   ProcRegua(Len(aSX3))

   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
      If !dbSeek(aSX3[i,3])
         If !(aSX3[i,1]$cAlias)
            lSX3	:= .T.
            cAlias  += aSX3[i,1]+"/"
            aAdd(aArqUpd,aSX3[i,1])
         EndIf
         RecLock("SX3",.T.)
		 For j:=1 To Len(aSX3[i])
            If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != NIL
              
               FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
            EndIf
         Next j
         
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") //
      Endif
   Next i

   If lSX3
      cTexto += "Foram incluídos campos nas seguintes tabelas: " + cAlias + CHR(13) + CHR(10)
   EndIf
   
   cAlias := ""
    
   ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !dbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aSX6Estrut[j])))
					FieldPut(FieldPos(aSX6Estrut[j]),aSX6[i,j])
				EndIf
			Next j
            dbCommit()
        	MsUnLock()
			IncProc("Atualizando Parametros...")
		 EndIf
	  EndIf
   Next i

   If lSX6
      cTexto += 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   Else
      cTexto += 'Parâmetro MV_AVG0141 já existem na base: ' +NL   
   EndIf
   
   ///////////////////////
   //Atualização de Help//
   ///////////////////////

   ////////////
   //Problema//
   ////////////

   // Portugues
   Aadd(aHelpPor,"O Pedido de Venda não poderá ser ")
   Aadd(aHelpPor,"liberado porque está sendo utilizado ")
   Aadd(aHelpPor,"apenas para controle de saldo " )
   Aadd(aHelpPor,"(relacionado ao pedido de exportação).")   
   
   // Espanhol
   Aadd(aHelpSpa,"O Pedido de Venda não poderá ser ")
   Aadd(aHelpSpa,"liberado porque está sendo utilizado ")
   Aadd(aHelpSpa,"apenas para controle de saldo " )
   Aadd(aHelpSpa,"(relacionado ao pedido de exportação).")   

   // Ingles
   Aadd(aHelpEng,"O Pedido de Venda não poderá ser ")
   Aadd(aHelpEng,"liberado porque está sendo utilizado ")
   Aadd(aHelpEng,"apenas para controle de saldo " )
   Aadd(aHelpEng,"(relacionado ao pedido de exportação).")   

   ///////////
   //Solução//
   ///////////

   // Portugues
   Aadd(aSoluPor,"Apenas os Pedidos de Venda relacionados  " )
   Aadd(aSoluPor,"a Embarques poderão ser liberados quando " )
   Aadd(aSoluPor,"o fluxo alternativo de integração entre  " )
   Aadd(aSoluPor,"o SigaEEC e SigaFAT (MV_AVG0141) estiver " )
   Aadd(aSoluPor,"habilitado." )

   // Espanhol
   Aadd(aSoluSpa,"Apenas os Pedidos de Venda relacionados  " )
   Aadd(aSoluSpa,"a Embarques poderão ser liberados quando " )
   Aadd(aSoluSpa,"o fluxo alternativo de integração entre  " )
   Aadd(aSoluSpa,"o SigaEEC e SigaFAT (MV_AVG0141) estiver " )
   Aadd(aSoluSpa,"habilitado." )

   // Ingles
   Aadd(aSoluEng,"Apenas os Pedidos de Venda relacionados  " )
   Aadd(aSoluEng,"a Embarques poderão ser liberados quando " )
   Aadd(aSoluEng,"o fluxo alternativo de integração entre  " )
   Aadd(aSoluEng,"o SigaEEC e SigaFAT (MV_AVG0141) estiver " )
   Aadd(aSoluEng,"habilitado." )
	
   PutHelp("PAVG0005372",aHelpPor,aHelpEng,aHelpSpa,.T.)
   PutHelp("SAVG0005372",aSoluPor,aSoluEng,aSoluSpa,.T.)
    
End Sequence

Return cTexto   
