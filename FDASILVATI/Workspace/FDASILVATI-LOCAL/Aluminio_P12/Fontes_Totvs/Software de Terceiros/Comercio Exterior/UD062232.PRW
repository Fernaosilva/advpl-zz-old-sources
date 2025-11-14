#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"   
#INCLUDE "EEC.CH"

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16
#define BLOCK_READ 1024
#define TAB CHR(9)

/*
Funcao      : UD062232
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Update de Acerto de Base
Autor       : Diogo Felipe
Data/Hora   : 27/02/2009
Revisao     :
Obs.        :
*/  

*--------------------------------*
User Function UD062232(lAmbiente)
*--------------------------------*  
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
                                   	
Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd 

Begin Sequence
   Set Dele On

   lHistorico := MsgYesNo("Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faça um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
   lEmpenho	  := .F.
   lAtuMnu	  := .F.

   Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do Dicionário"

   Activate Window oMainWnd ;
       On Init If(lHistorico,(Processa({|lEnd| EDCProc(@lEnd)},"Processando","Aguarde, processando preparação dos arquivos...",.F.) , Final("Atualização efetuada!")),oMainWnd:End())

End Sequence
	   
Return     

/*
Funcao      : EDCProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Diogo Felipe dos Santos
Data/Hora   : 29/01/2009 - 09:50	
Revisao     :
Obs.        :                            			
*/

*-------------------------*
Static Function EDCProc(lEnd) 
*-------------------------*
Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

Private NL      := CHR(13) + CHR(10)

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
			 nModulo := 50 //SIGAEDC
			 lMsFinalAuto := .F.
			 cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
	  		 ProcRegua(1)
       		 // Atualiza o dicionario de dados.³
			 IncProc("Analisando Dicionário de Dados...")
			 cTexto += EDCAtuSX6()
			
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
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualização da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				 EndIf
			 Next nX		
			 RpcClearEnv()
			 If !( lOpen := MyOpenSm0Ex() )
				Exit 
			 EndIf 
		 Next nI 
		   
		 If lOpen
			
			cTexto := "Log da atualização "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			
			Define FONT oFont NAME "Mono AS" Size 5,12   //6,15
			Define MsDialog oDlg Title "Atualização concluída." From 3,0 to 340,417 Pixel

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
Funcao      : EDCAtuSx6
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Criação de novo parâmetro
Autor       : Diogo Felipe dos Santos
Data/Hora   : 27/02/2009 - 09:42
Revisao     :
Obs.        :
*/

*------------------------*
Static Function EDCAtuSX6()    
*------------------------*
Local aSX6           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX6	         := .F.
Local cTexto         := ''
Local cAlias         := '' 

Begin Sequence
   aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
               "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criação de novo parâmetro no dicionário SX6
   aAdd(aSX6,{	Space(2),; 		                            	//Filial
		"MV_EDC0004",;	                                        //Variável
		"L",;				                                    //Tipo
		"Habilita (conteudo = T) / Desabilita(conteudo =F)",;   //Descrição
		"Habilita (conteudo = T) / Desabilita(conteudo =F)",;   //Descrição SPA
		"Habilita (conteudo = T) / Desabilita(conteudo =F)",;	//Descrição ENG
		"a comparacao de estruturas nas validacoes do",;        //Complemento Descrição
		"a comparacao de estruturas nas validacoes do",;		//Complemento Descrição SPA
		"a comparacao de estruturas nas validacoes do",;		//Complemento Descrição ENG
		"modulo DrawBack.",;                                    //Complemento 2 Descrição
		"modulo DrawBack.",;									//Complemento 2 Descrição SPA
		"modulo DrawBack.",;									//Complemento 2 Descrição ENG
		"F",;                                                   //Conteúdo
		"F",;                                                   //Conteúdo SPA
		"F",;                                                   //Conteúdo ENG
		"S",;                                                   //Proprietário
		"N"})                                                   //Pyme

   ProcRegua(Len(aSX6))

   DbSelectArea("SX6")
   SX6->(DbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !DbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
            DbCommit()
        	MsUnlock()
			IncProc("Atualizando Parâmetros...")
		 EndIf
	  EndIf
   Next i

   If lSX6
      cTexto := 'Incluidos novos parâmetros. Verifique as suas configuracoes e funcionalidades : '+cAlias+NL       
   Else
      cTexto := 'Os parâmetros já estavam corretos, não foi necessário efetuar atualização'
   EndIf

End Sequence

Return cTexto

      
/*
Funcao      : MyOpenSM0Ex
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Efetua a abertura do SM0 exclusivo
Autor       : Julio de Paula Paz
Data/Hora   : 18/12/2006 - 14:05
Revisao     :
Obs.        :
*/
 
*---------------------------*
Static Function MyOpenSM0Ex()                 	
*---------------------------*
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
      Aviso( "Atencao !", "Não foi possível a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
   EndIf                                 
End Sequence

Return( lOpen ) 
