#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
/*
Funcao      : UDLEADTIME
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualização da tabela SX3	
Autor       : Thiago Rinaldi Pinto
Data/Hora   : 16/02/2009
Revisao     :
Obs.        :
*/
User Function UDLEADTIME() 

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
       On Init If(lHistorico,(Processa({|lEnd| EDCProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())

End Sequence
	   
Return

/*
Funcao      : EDCProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Alessandro A. Ferreira
Revisao     :
Obs.        :
*/

Static Function EDCProc(lEnd)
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
			 nModulo := 50 //SIGAEIC
			 lMsFinalAuto := .F.
			 cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
	  		 ProcRegua(1)
       		 // Atualiza o dicionario de dados.³
			 IncProc("Analisando Dicionario de Dados...")
			 cTexto += EDCAtu()
			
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
Funcao      : EDCAtu
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : 
Autor       : Thiago Rinaldi Pinto	
Data/Hora   : 01/07/2008
Revisao     :
Obs.        :
*/

*-----------------------------------------------------------------------------------*
Static Function EDCAtu()
*-----------------------------------------------------------------------------------*
Local cTexto    := ''
Local aSX3 := {}
Local cFilUsado := cFilEDC := ""

Begin Sequence
 
/////////////////////      
//Criação de Campos// 
///////////////////// 
SX3->(DbSetOrder(2))     
If SX3->(MsSeek("B1_FILIAL"))
   cFilUsado := SX3->X3_USADO
EndIf

If SX3->(MsSeek("EDC_RE"))
   cFilEDC := SX3->X3_USADO
EndIf
 
     Aadd(aSX3,{"SB1",;	                   //Arquivo
                "I4",;					   //Ordem
 			    "B1_LEADTI",;	           //Campo    
			    "N",;			               //Tipo
 		        3,;			               //Tamanho
			    0,;						   //Decimal
			    "Lead Time",;                   //Titulo
			    ,;                           //Titulo SPA
			    ,;		                   //Titulo ENG
			    "Lead Time de Producao",;      //Descricao
			    ,;                           //Descricao SPA
			    ,;                    	   //Descricao ENG
			    "",;    			       //Picture
			    "Positivo()",;           			   //VALID
			    cFilUsado,;   	   				   //USADO
  			    "",;					       //RELACAO
			    ,;						   //F3
			    1,;						   //NIVEL
			    "",;			    	       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "S"})						   //PYME      

     Aadd(aSX3,{"EDC",;	                   //Arquivo
                "13",;					   //Ordem
 			    "EDC_LEADTI",;	           //Campo    
			    "N",;			               //Tipo
 		        3,;			               //Tamanho
			    0,;						   //Decimal
			    "Lead Time",;                   //Titulo
			    ,;                           //Titulo SPA
			    ,;		                   //Titulo ENG
			    "Lead Time de Producao",;      //Descricao
			    ,;                           //Descricao SPA
			    ,;                    	   //Descricao ENG
			    "",;    			       //Picture
			    "",;           			   //VALID
			    cFilEDC,;   	   				   //USADO
  			    "",;					       //RELACAO
			    ,;						   //F3
			    1,;						   //NIVEL
			    "",;			    	       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "S"})						   //PYME   

     Aadd(aSX3,{"SB1",;	                   //Arquivo
                "I5",;					   //Ordem
 			    "B1_ESTSIM",;	           //Campo    
			    "C",;			               //Tipo
 		        AvSX3("B1_COD",AV_TAMANHO),;			               //Tamanho
			    0,;						   //Decimal
			    "Similar",;                //Titulo
			    ,;                         //Titulo SPA
			    ,;		                   //Titulo ENG
			    "Estrutura Similar",;      //Descricao
			    ,;                         //Descricao SPA
			    ,;                    	   //Descricao ENG
			    "",;    			       //Picture
			    "",;           			   //VALID
			    cFilEDC,;   	   		   //USADO
  			    "",;					   //RELACAO
			    ,;						   //F3
			    1,;						   //NIVEL
			    "",;			    	   //RESERV
    			,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ".F.",;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "S"})						   //PYME   

aHelpProb := {}
aAdd(aHelpProb,{"B1_LEADTI",{"Lead Time de Produção em Dias"," para a quantidade base da estrutura."}})
aAdd(aHelpProb,{"B1_ESTSIM",{"Estrutura de produto similar."}})

cTexto := X3Atu(aSX3)
cHelp  := AcertaHelp(aHelpProb,"P")
If !Empty(cHelp)
   cTexto += Chr(13)+Chr(10)+"Atualizado help de campo: "+cHelp
EndIf
If Empty(cTexto)
   cTexto := "Não foram necessárias atualizações para essa ambiente"
EndIf

End Sequence

Return cTexto 

/*
Funcao      : X3Atu()
Parametros  : aSX3
Retorno     : Nenhum
Objetivos   : Atualizar SX3
Autor       : Alessandro Alves Ferreira - AAF
Data/Hora   : 27/05/2008
Revisao     : Saimon Vinicius Gava - Compatibilizando para a P10 07/08/2008
Obs.        : 
*/
***************************
Static Function X3Atu(aSX3)
***************************
Local lSX3 := .F.
Local i, j
Local aEstrut:={}
Local cAlias := ""
Local cTexto := ""

   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
               "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
               "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
               "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

ProcRegua(Len(aSX3))

SX3->( DbSetOrder(2) )

For i:= 1 To Len(aSX3)
   If !Empty(aSX3[i][1])
	  If !SX3->( DbSeek(aSX3[i,3]) )
	     lSX3 := .T.
		 If aScan(aArqUpd,{|x| x == AllTrim(aSX3[i][1])}) == 0 //!(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			aAdd(aArqUpd,AllTrim(aSX3[i,1]))
		 EndIf
         
         RecLock("SX3",.T.)
		 For j:=1 To Len(aSX3[i])
			 If FieldPos(aEstrut[j]) > 0 .AND. aSX3[i,j] != nil
				SX3->(FieldPut(FieldPos(aEstrut[j]),aSX3[i,j]))
			 EndIf
		 Next j
		 SX3->(dbCommit())
		 SX3->(MsUnLock())
		 
	  ElseIf aScan(aArqUpd,{|x| x == AllTrim(aSX3[i][1])}) == 0 .AND. ChkFile(aSX3[i,1]) .AND. (aSX3[i,1])->(FieldPos(aSX3[i,3])) == 0
	     lSX3 := .T.
	     cAlias += aSX3[i,1]+"/"
		 aAdd(aArqUpd,AllTrim(aSX3[i,1]))
	  EndIf
   EndIf
   IncProc("Atualizando Dicionario de Dados...")
Next i

If lSX3
   cTexto += 'Foram alteradas as estruturas das seguintes tabelas : ' + cAlias + Chr(13)+Chr(10)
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

Static Function AcertaHelp(aHelp,cTipo)
Local i, j
Local cCpoAtu := ""

For i:= 1 To Len(aHelp)
         
   cHelp := ""
   For j := 1 To Len(aHelp[i][2])
      cHelp += aHelp[i][2][j]+Chr(13)+Chr(10)
   Next j
      
   If Upper(Alltrim(Ap5GetHelp(aHelp[i][1]))) <> Upper(Alltrim(cHelp))
      PutHelp(cTipo+aHelp[i][1],aHelp[i][2],aHelp[i][2],aHelp[i][2],.T.)
     
      cCpoAtu += aHelp[i][1] + Chr(13)+Chr(10)
   Endif
   
Next i

Return cCpoAtu
