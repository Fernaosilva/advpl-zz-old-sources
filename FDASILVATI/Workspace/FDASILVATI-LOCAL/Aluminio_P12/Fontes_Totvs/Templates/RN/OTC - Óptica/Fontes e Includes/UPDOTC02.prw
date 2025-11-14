#INCLUDE "Protheus.ch"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | UpdOTC02 ³ Autor ³Vendas e CRM           ³ Data ³ 11.11.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao de X3 e X1 Template OTICA       				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Template OTICA		                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UpdOTC02() //Para maiores detalhes sobre a utlizacao deste fonte consulte FNC 10010
					    
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| GraProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GRAProc  ³ Autor ³Ricardo Berti          ³ Data ³ 18.02.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COL_GRA                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GRAProc(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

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
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 12 // MODULO COMPRAS    // -> 2 -> 12 -> Modulo Loja

			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX3) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += GRAAtuSX3()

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
					Aviso("Atenção!","Ocorreu um erro desconhecido durante a atualização da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionário e da tabela.",{"Continuar"},2)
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
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Atualização concluída." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	

Return(.T.)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GRAAtuSX3 ³ Autor ³Ricardo Berti          ³ Data ³ 18.02.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COL_GRA                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GRAAtuSX3()
Local aEstrut        := {}
Local aSX3           := {}
Local cTexto         := ''
Local cAlias         := ''
Local i              := 0
Local j              := 0

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

/*
//--Pesquisa um campo existente para gravar o Reserv e o Usado
	If SX3->(MsSeek("LJX_NFSAID")) //Este campo e obrigatorio e permite alterar
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReservObrig := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsadoObrig  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		
*/

//Atualização de campos do Template ref. ao grupo de campos

dbSelectArea("SXG")
dbSelectArea("SX3")
SX3->(DbSetOrder(2))	

If SXG->(dbSeek("018"))

	If SX3->(dbSeek("L1_DOCPED")) .And. (SX3->X3_GRPSXG <> "018" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "018"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE         
			Aadd(aSX3,{"SL1"})
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LQ_DOCPED")) .And. (SX3->X3_GRPSXG <> "018" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "018"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "SLQ"}) == 0
				Aadd(aSX3,{"SLQ"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
EndIf

If SXG->(dbSeek("001"))

	If SX3->(dbSeek("LF4_CLIENT")) .And. (SX3->X3_GRPSXG <> "001" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "001"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE                      
		  	If Ascan(aSX3,{ |x| x[1] == "LF4"}) == 0
				Aadd(aSX3,{"LF4"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
   	EndIf
EndIF

If SXG->(dbSeek("002"))

	If SX3->(dbSeek("LF4_LOJA")) .And. (SX3->X3_GRPSXG <> "002" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "002"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "LF4"}) == 0
				Aadd(aSX3,{"LF4"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
EndIf
	
If SXG->(dbSeek("030"))
                  
	//Chama atualizacao do X1 para produto:
	OTCSX1(,SXG->XG_SIZE)
	
	If SX3->(dbSeek("B2_COD")) .And. (SX3->X3_GRPSXG <> "030" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "030"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "SB2"}) == 0
				Aadd(aSX3,{"SB2"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("B9_COD")) .And. (SX3->X3_GRPSXG <> "030" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "030"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		 	If Ascan(aSX3,{ |x| x[1] == "SB9"}) == 0
				Aadd(aSX3,{"SB9"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("C7_PRODUTO")) .And. (SX3->X3_GRPSXG <> "030" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "030"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "SC7"}) == 0
				Aadd(aSX3,{"SC7"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("L2_PRODUTO")) .And. (SX3->X3_GRPSXG <> "030" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "030"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "SL2"}) == 0
				Aadd(aSX3,{"SL2"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LR_PRODUTO")) .And. (SX3->X3_GRPSXG <> "030" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "030"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "SLR"}) == 0
				Aadd(aSX3,{"SLR"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LF3_PRODUT")) .And. (SX3->X3_GRPSXG <> "030" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "030"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "LF3"}) == 0
				Aadd(aSX3,{"LF3"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LF5_COD")) .And. (SX3->X3_GRPSXG <> "030" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "030"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "LF5"}) == 0
				Aadd(aSX3,{"LF5"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LF5_CODORI")) .And. (SX3->X3_GRPSXG <> "030" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "030"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "LF5"}) == 0
				Aadd(aSX3,{"LF5"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("B1_DSCTRIG")) .And. (SX3->X3_GRPSXG <> "030" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "030"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "SB1"}) == 0
				Aadd(aSX3,{"SB1"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("B1_CDGENER")) .And. (SX3->X3_GRPSXG <> "030" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "030"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "SB1"}) == 0
				Aadd(aSX3,{"SB1"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf 
	If SX3->(dbSeek("D3_CODORI ")) .And. (SX3->X3_GRPSXG <> "030" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "030"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "SD3"}) == 0
				Aadd(aSX3,{"SD3"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("L2_CODGENE")) .And. (SX3->X3_GRPSXG <> "030" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "030"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "SL2"}) == 0
				Aadd(aSX3,{"SL2"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LR_CODGENE")) .And. (SX3->X3_GRPSXG <> "030" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "030"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "SLR"}) == 0
				Aadd(aSX3,{"SLR"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()          
	EndIf  
	If SX3->(dbSeek("D2_CODGENE")) .And. (SX3->X3_GRPSXG <> "030" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "030"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "SD2"}) == 0
				Aadd(aSX3,{"SD2"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()          
	EndIf
EndIf
 

If SXG->(dbSeek("033"))
     
	//Chama atualizacao do X1 para produto:
	OTCSX1(SXG->XG_SIZE,)
	
	If SX3->(dbSeek("E1_MSFIL")) .And. (SX3->X3_GRPSXG <> "033" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "033"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "SE1"}) == 0
				Aadd(aSX3,{"SE1"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf 
	
	If SX3->(dbSeek("LF2_FILIAL")) .And. (SX3->X3_GRPSXG <> "033" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "033"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "LF2"}) == 0
				Aadd(aSX3,{"LF2"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LF3_FILIAL")) .And. (SX3->X3_GRPSXG <> "033" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "033"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "LF3"}) == 0
				Aadd(aSX3,{"LF3"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LF4_FILIAL")) .And. (SX3->X3_GRPSXG <> "033" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "033"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "LF4"}) == 0
				Aadd(aSX3,{"LF4"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LF5_FILIAL")) .And. (SX3->X3_GRPSXG <> "033" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "033"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "LF5"}) == 0
				Aadd(aSX3,{"LF5"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LF5_MSFIL")) .And. (SX3->X3_GRPSXG <> "033" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "033"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "LF5"}) == 0
				Aadd(aSX3,{"LF5"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LF6_FILIAL")) .And. (SX3->X3_GRPSXG <> "033" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "033"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "LF6"}) == 0
				Aadd(aSX3,{"LF6"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("D3_MSFIL ")) .And. (SX3->X3_GRPSXG <> "033" .Or. SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_GRPSXG WITH "033"
		If SX3->X3_TAMANHO <> SXG->XG_SIZE
			Replace X3_TAMANHO WITH SXG->XG_SIZE
		  	If Ascan(aSX3,{ |x| x[1] == "SD3"}) == 0
				Aadd(aSX3,{"SD3"})
	  		EndIf
		EndIf
		dbCommit()
		MSUnlock()        
	EndIf   
	  
	//Especificos
	If SX3->(dbSeek("E1_LJPEDID"))
		RecLock("SX3")
		Replace X3_TAMANHO WITH (6+1+FWSizeFilial()) //OS + '-' + Filial
		  	If Ascan(aSX3,{ |x| x[1] == "SE1"}) == 0
				Aadd(aSX3,{"SE1"})
	  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	
	If SX3->(dbSeek("LF5_CV"))
		RecLock("SX3")
		Replace X3_TAMANHO WITH (6+1+FWSizeFilial()) //OS + '-' + Filial
		  	If Ascan(aSX3,{ |x| x[1] == "LF5"}) == 0
				Aadd(aSX3,{"LF5"})
	  		EndIf
		dbCommit()
		MSUnlock()        
    EndIf
EndIf

ProcRegua(Len(aSX3))

SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
	EndIf
Next i

If Len(aSX3) > 0
	cTexto := 'Foram alterados os dicionarios das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Microsiga             ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyOpenSM0Ex()

Local lOpen := .F. 
Local nLoop := 0 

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

Return( lOpen ) 
 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |OTCSX1 	 | Autor ³Microsiga             ³ Data ³11/11/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX1						                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OTCSX1(nTamFilial,nTamProd)
    
Local nTamSX1 	:= 0
Local aArea 	:= GetArea()

If !Empty(nTamFilial)
	DBSelectArea("SX1")
	DBSetOrder(1)
	nTamSX1 := Len(SX1->X1_GRUPO)
	If DBSeek(PADR("OTCR01",nTamSX1)+"02")
  		RecLock("SX1",.F.)
  		Replace X1_TAMANHO with nTamFilial
  		MsUnLock()
	EndIf  
	If DBSeek(PADR("OTCR09",nTamSX1)+"01")
  		RecLock("SX1",.F.)
  		Replace X1_TAMANHO with nTamFilial
  		MsUnLock()
	EndIf
	If DBSeek(PADR("OTCR09",nTamSX1)+"02")
  		RecLock("SX1",.F.)
  		Replace X1_TAMANHO with nTamFilial
  		MsUnLock()
	EndIf 
	If DBSeek(PADR("OTCR05",nTamSX1)+"04")
  		RecLock("SX1",.F.)
  		Replace X1_TAMANHO with nTamFilial
  		MsUnLock()
	EndIf
	If DBSeek(PADR("OTCR05",nTamSX1)+"05")
  		RecLock("SX1",.F.)
  		Replace X1_TAMANHO with nTamFilial
  		MsUnLock()
	EndIf
EndIf

If  !Empty(nTamProd)  
	DBSelectArea("SX1")
	DBSetOrder(1)
	nTamSX1 := Len(SX1->X1_GRUPO)
	If DBSeek(PADR("OTCR06",nTamSX1)+"01")
  		RecLock("SX1",.F.)
  		Replace X1_TAMANHO with nTamProd
  		MsUnLock()
	EndIf  
	If DBSeek(PADR("OTCR06",nTamSX1)+"02")
  		RecLock("SX1",.F.)
  		Replace X1_TAMANHO with nTamProd
  		MsUnLock()
	EndIf  
	If DBSeek(PADR("OTCA04",nTamSX1)+"01")
  		RecLock("SX1",.F.)
  		Replace X1_TAMANHO with nTamProd
  		MsUnLock()
	EndIf  
	If DBSeek(PADR("OTCA04",nTamSX1)+"02")
  		RecLock("SX1",.F.)
  		Replace X1_TAMANHO with nTamProd
  		MsUnLock()
	EndIf  
	If DBSeek(PADR("OTCA04",nTamSX1)+"03")
  		RecLock("SX1",.F.)
  		Replace X1_TAMANHO with nTamProd
  		MsUnLock()
	EndIf     
		If DBSeek(PADR("OTCA02",nTamSX1)+"01")
  		RecLock("SX1",.F.)
  		Replace X1_TAMANHO with nTamProd
  		MsUnLock()
	EndIf  
EndIf       

         
If (Empty(nTamFilial) .AND. Empty(nTamProd))
	MsgAlert("Ocorreu erro ao atualizar o dicionario de pergunte")
EndIf

RestArea(aArea)
Return