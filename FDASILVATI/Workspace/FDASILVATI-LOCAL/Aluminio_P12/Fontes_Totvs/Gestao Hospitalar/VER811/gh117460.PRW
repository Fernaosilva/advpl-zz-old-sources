#INCLUDE "protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH117460  ³ Autor ³ MICROSIGA             ³ Data ³ 31/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Programa Atualizador do BOPS 117460                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function GH117460()
 Local lRet   := .F.
 cArqEmp 					:= "SigaMat.Emp"
 __cInterNet 	:= Nil
 
 Private cMessage
 Private aArqUpd	 := {}
 Private aREOPEN	 := {}
 Private oMainWnd
 Private nModulo 	:= 51 // modulo SIGAHSP
 
 Set Dele On
 
 lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faça um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
 lEmpenho				:= .F.
 lAtuMnu					:= .F.
 
 DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário"
 
 ACTIVATE WINDOW oMainWnd 	ON INIT If(	lHistorico,(Processa({|lEnd| ProcATU(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , IIF(lRet, Final("Atualização efetuada!"), oMainWnd:End())), oMainWnd:End())/*Final("Atualização efetuada!")),oMainWnd:End())*/
 
Return()
 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcATU   ³ Autor ³                       ³ Data ³17/10/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcATU(lEnd)
 Local cTexto    	:= ""
 Local cFile     	:= ""
 Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
 Local nRecno    	:= 0
 Local nI        	:= 0
 Local nX        	:= 0
 Local aRecnoSM0 	:= {}
 Local lOpen     	:= .F.
 
 ProcRegua(1)
 IncProc("Verificando integridade dos dicionários....")
 If ( lOpen := MyOpenSm0Ex() )
 
 	DbSelectArea("SM0")
 	dbGotop()
 	While !Eof()
   		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0
 			aAdd(aRecnoSM0,{Recno(),M0_CODIGO})
 		EndIf			
 		dbSkip()
 	EndDo	
 
 	If lOpen
 		For nI := 1 To Len(aRecnoSM0)
 			SM0->(dbGoto(aRecnoSM0[nI,1]))
 			RpcSetType(2)
 			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
  		nModulo := 51 // modulo SIGAHSP
 			lMsFinalAuto := .F.
 			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
 			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
 
 			ProcRegua(8)
 
 			Begin Transaction
  	
 			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 			//³Atualiza os indices.³
 			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 			IncProc("Analisando arquivos de índices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
 			cTexto += GeraSIX()
 
 			End Transaction
 	
 			__SetX31Mode(.F.)
 			For nX := 1 To Len(aArqUpd)
 				IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
 				If Select(aArqUpd[nx])>0
 					DbSelectArea(aArqUpd[nx])
 					dbCloseArea()
 				EndIf
 				X31UpdTable(aArqUpd[nx])
 				If __GetX31Error()
 					Alert(__GetX31Trace())
	 				Aviso("Atenção!","Ocorreu um erro desconhecido durante a atualização da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
	 				cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
	 			EndIf
	 			DbSelectArea(aArqUpd[nx])
	 		Next nX		
  
	 		RpcClearEnv()
	 		If !( lOpen := MyOpenSm0Ex() )
	 			Exit
	 	 EndIf
	 	Next nI
	 	
	 	If lOpen
	 		
	 		cTexto 				:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
	 		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
	 		
	 		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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
 	Aviso( "Atenção !", "Não foi possível a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
 EndIf
 
Return(lOpen)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSIX  ³ Autor ³ Antonio               ³ Data ³ 31/01/07 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GeraSIX()
 Local aArea 			:= GetArea()
 Local i      		:= 0
 Local j      		:= 0
 Local aRegs  		:= {}
 Local cTexto 		:= ''
 Local lInclui		:= .F.

 DbSelectArea("SIX")
 DbSetOrder(1)  

 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Inclusao do indice 5 da GO0                  ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 aRegs  		:= {}
 aAdd(aRegs,{"GO0","1","GO0_FILIAL+GO0_NUMORC                                                                                                                                           ","Num. Orcamen                                                          ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})
 aAdd(aRegs,{"GO0","2","GO0_FILIAL+GO0_REGATE                                                                                                                                           ","Reg Ate                                                               ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})
 aAdd(aRegs,{"GO0","3","GO0_FILIAL+GO0_CODPRO+GO0_NUMORC                                                                                                                                ","Cod Proced. + Num. Orcamen                                            ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})
 aAdd(aRegs,{"GO0","4","GO0_FILIAL+GO0_NOMPAC                                                                                                                                           ","Nome do Paciente                                                      ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})
 aAdd(aRegs,{"GO0","5","GO0_FILIAL+GO0_REGGER                                                                                                                                           ","Codigo do Paciente                                                    ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})

 DbSelectArea("SIX")
 DbSetOrder(1)
 For i := 1 To Len(aRegs)

  DbSetOrder(1)
  lInclui := !MsSeek(aRegs[i, 1] + aRegs[i, 2])

  cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
 
  RecLock("SIX", lInclui)
   For j := 1 to FCount()
    If j <= Len(aRegs[i])
    	FieldPut(j,aRegs[i,j])
    Endif
   Next
  MsUnlock()
 Next i               

 RestArea(aArea)
Return('SIX : ' + cTexto  + CHR(13) + CHR(10))