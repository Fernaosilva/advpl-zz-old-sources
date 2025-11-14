#INCLUDE "protheus.ch"
#INCLUDE "UPDGHPAD.ch"
                      
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ UPDGH017()≥ Autor ≥ Microsiga             ≥ Data ≥ 15.12.10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Atualizacao das tabelas do GH    				            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Gestao Hospitalar                                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Nenhum                                                      ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±                 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

User Function UPDGH017()
    
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Inicializa variaveis                                                       |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}   
Local aRecnoSM0 	:= {}  
Local lOpen     	:= .F.  
Private nModulo 	:= 51 // modulo SIGAHSP
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {} 
Private oMainWnd 
Private cCadastro := STR0001 // "Compatibilizador de Dicion·rios x Banco de dados"
Private cCompat   := "UPDGH017"
Private cFnc      := "00000028837/2010"
Private cRef      := "Processo OrÁamento"
Set Dele On      
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Monta texto para janela de processamento                                   ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
aadd(aSays,STR0002)  //"Esta rotina ir· efetuar a compatibilizaÁ„o dos dicion·rios e banco de dados,"
aadd(aSays,STR0003)//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,STR0004 + cRef)  //"   ReferÍncia: "
aadd(aSays," ")
aadd(aSays, STR0005)   //"AtenÁ„o: efetuar backup dos dicion·rios e do banco de dados previamente "
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Monta botoes para janela de processamento                                  ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Exibe janela de processamento                                              ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
FormBatch( cCadastro, aSays, aButtons,, 230 )
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Processa calculo                                                           ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If  nOpca == 1
	If  Aviso(STR0006, STR0007, {"Sim","N„o"}) == 1
          Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0008,STR0009,.F.)//"Processando", "Aguarde , processando preparaÁ„o dos arquivos"
    Endif
Endif
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Fim do programa                                                            |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Return()


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ProcATU   ≥ Autor ≥                       ≥ Data ≥  /  /    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao dos arquivos           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function ProcATU(lEnd,aRecnoSM0,lOpen)
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0 
Local cCodigo		:= ""


ProcRegua(1)
IncProc(STR0010)//"Verificando integridade dos dicion·rios...."

   	If lOpen  
   		
		lSel:=.F.
		For nI := 1 To Len(aRecnoSM0)
			DbSelectArea("SM0")
   			DbGotop()
			SM0->(dbGoto(aRecnoSM0[nI,9]))
					
			If !aRecnoSM0[nI,1]    
				loop
			Endif 
			lSel:=.T.   
						
			RpcSetType(2)
			RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
			
 			nModulo := 51 // modulo SIGAHSP
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0025 + aRecnoSM0[nI][2]//"Grupo Empresa: "

			ProcRegua(8)
            

			If  SM0->M0_CODIGO <> cCodigo   //SÛ ir· executar manutenÁ„o no SX se For Grupo Empresas Diferentes
			
				Begin Transaction


				IncProc("Analisando Dicionario de Perguntas...")
				cTexto += GeraSX1()
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥Atualiza o dicionario de dados.≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				
				IncProc("Analisando Tabelas...")
				cTexto += GeraSX2()
       			            
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥Atualiza o dicionario de dados.≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

				IncProc("Analisando Dicionarios...")
       			cTexto += GeraSX3()  

				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥Atualiza o dicionario de dados.≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				
				IncProc("Analisando arquivos de Ìndices.")
				cTexto += GeraSIX()

       			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥Atualiza os Consulta padrao.≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				IncProc("Analisando Consulta Padr„o...")
 				cTexto += GeraSXB()      			 
       			
      			End Transaction
	        
	
				cCodigo := SM0->M0_CODIGO
			Endif 
			
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(STR0016 +"["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0017,STR0019 + aArqUpd[nx] + STR0018 ,{STR0030},2) //"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : " //". Verifique a integridade do dicionario e da tabela."  // "Continuar"
					cTexto += STR0019 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
				dbSelectArea(aArqUpd[nx])
			Next nX	

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit
		 EndIf
		Next nI
		
		If lOpen
			
			cTexto 				:= STR0020 + CHR(13) + CHR(10) + cTexto //"Log da atualizacao "
			
				If !lSel 
					cTexto+= STR0026//"N„o foram selecionadas nenhuma empresa para AtualizaÁ„o"
				Endif
			__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE STR0021+" ["+cFnc+"]"+ STR0022  From 3,0 to 340,417 PIXEL  //"Atualizador   Atualizacao concluida."
				@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont:=oFont
				DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
				DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
	
		EndIf
		
	EndIf
		

Return(Nil)


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥MyOpenSM0Ex≥ Autor ≥Sergio Silveira       ≥ Data ≥07/01/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Efetua a abertura do SM0 exclusivo                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao FIS                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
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
	Aviso( STR0017, STR0023, { "Ok" }, 2 ) //AtenÁ„o , "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf

Return( lOpen )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ UpdEmp   ≥ Autor ≥ Luciano Aparecido     ≥ Data ≥ 15.05.07 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Trata Empresa. Verifica as Empresas para Atualizar         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao PLS                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

static function  UpdEmp(aRecnoSM0,lOpen) 
		
Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := STR0027  //"Escolha a(s) Empresa(s) que ser·(„o) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil                                
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0008,STR0009,.F.)} //"Processando","Aguarde, processando preparaÁ„o dos arquivos"
Local nI :=0
Local aRecSM0 :={}

Private lChk     := .F.
Private oLbx := Nil


If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")


 /////////////////////////////////////////
//| Carrega o vetor conforme a condicao |/
//////////////////////////////////////////
	dbGotop()
		
	aRecSM0:=FWLoadSM0()		
		

	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI 

///////////////////////////////////////////////////
//| Monta a tela para usuario visualizar consulta |
///////////////////////////////////////////////////
	If Len( aRecnoSM0 ) == 0
   		Aviso( cTitulo, STR0028, {"Ok"} ) //"Nao existe bancos a consultar"
   	Return
Endif

DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
   
@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
   " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" ;
   SIZE 335,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())

oLbx:SetArray( aRecnoSM0)
oLbx:bLine := {|| {Iif(aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
                       aRecnoSM0[oLbx:nAt,2],;
                       aRecnoSM0[oLbx:nAt,3],;
                       aRecnoSM0[oLbx:nAt,4],;
                       aRecnoSM0[oLbx:nAt,5],;
                       aRecnoSM0[oLbx:nAt,6],;
                       aRecnoSM0[oLbx:nAt,7],;
                       aRecnoSM0[oLbx:nAt,8],;
                       Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))}} 
     
////////////////////////////////////////////////////////////////////
//| Para marcar e desmarcar todos existem duas opÁoes, acompanhe...
////////////////////////////////////////////////////////////////////


@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0029 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
         ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
 
DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTER
Endif

Return


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX2  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSX2()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"GT9","                                        ","GT9990  ","Relac Orcamento Fat x Loja    ","Relac Orcamento Fat x Loja    ","Relac Orcamento Fat x Loja    ","                                        ","E","E","E",00," ","GT9_FILIAL+GT9_NUMFAT                                                                                                                                                                                                                                     ","S",51,"                                                                                                                                                                                                                                                              "})
AADD(aRegs,{"GTC","                                        ","GTC990  ","Historico Tratamento Clinica  ","Historico Tratamento Clinica  ","Historico Tratamento Clinica  ","                                        ","E","E","E",00," ","                                                                                                                                                                                                                                                          ","S",51,"                                                                                                                                                                                                                                                              "})
AADD(aRegs,{"GTD","                                        ","GTD990  ","Hist. Exame Clinico - Odonto  ","Hist. Exame Clinico - Odonto  ","Hist. Exame Clinico - Odonto  ","                                        ","E","E","E",00," ","                                                                                                                                                                                                                                                          ","S",51,"                                                                                                                                                                                                                                                              "})
AADD(aRegs,{"GTE","                                        ","GTE990  ","ConfiguraÁ„o Odontograma      ","ConfiguraÁ„o Odontograma      ","ConfiguraÁ„o Odontograma      ","                                        ","E","E","E",00," ","                                                                                                                                                                                                                                                          ","S",51,"                                                                                                                                                                                                                                                              "})
AADD(aRegs,{"GTF","                                        ","GTF990  ","Config. Odontograma Itens     ","Config. Odontograma Itens     ","Config. Odontograma Itens     ","                                        ","E","E","E",00," ","                                                                                                                                                                                                                                                          ","S",51,"                                                                                                                                                                                                                                                              "})
AADD(aRegs,{"GTG","                                        ","GTG990  ","Config. Itens Map. Imagens    ","Config. Itens Map. Imagens    ","Config. Itens Map. Imagens    ","                                        ","E","E","E",00," ","                                                                                                                                                                                                                                                          ","S",51,"                                                                                                                                                                                                                                                              "})
AADD(aRegs,{"GTH","                                        ","GTH990  ","Hist. Exame Clinico - Geral   ","Hist. Exame Clinico - Geral   ","Hist. Exame Clinico - Geral   ","                                        ","E","E","E",00," ","                                                                                                                                                                                                                                                          ","S",51,"                                                                                                                                                                                                                                                              "})
AADD(aRegs,{"GTI","                                        ","GTI990  ","Regi„o Mapeamento             ","Regi„o Mapeamento             ","Regi„o Mapeamento             ","                                        ","E","E","E",00," ","GTI_FILIAL+GTI_CODIGO                                                                                                                                                                                                                                     ","S",51,"                                                                                                                                                                                                                                                              "})

dbSelectArea("SX2")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SX2", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i


RestArea(aArea)
Return('SX2 : ' + cTexto  + CHR(13) + CHR(10))

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX3  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSX3()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aHelp	 := {}
Local aHelpE	:= {}
Local aHelpI	:= {}
Local cHelp  := ''
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"GA7","58","GA7_VINSB1","C",01,00,"Vinc Cad Pro","Vinc Cad Pro","Vinc Cad Pro","Possui Vinculo Cad Produt","Possui Vinculo Cad Produt","Possui Vinculo Cad Produt","@!                                           ","NaoVazio()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'0'                                                                                                                             ","      ",01,"ˇ¿"," "," "," ","S","A","R"," ","                                                                                                                                ","0=N„o;1=Sim                                                                                                                     ","0=N„o;1=Sim                                                                                                                     ","0=N„o;1=Sim                                                                                                                     ","                    ","                                                            ","                                                                                ","   ","1","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)
	
	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf
	
	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])
	
	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
	
	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "GA7_VINSB1"
aHelp := { " Informe se o procedimento possui  ",;
" vinculo com o cadastro de produtos ",;
" do modulo de Estoque, tabela (SB1)."}

cHelp := "GA7_VINSB1"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


aRegs  := {}
AADD(aRegs,{"GT9","01","GT9_FILIAL","C",FWSizeFilial(),00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal del Sistema     ","System Branch            ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÄÄ"," "," "," ","N","V"," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","033"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GT9","02","GT9_NUMFAT","C",06,00,"Num Orc Fat ","Num Orc Fat ","Num Orc Fat ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"ÅÄ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GT9","03","GT9_NUMLOJ","C",06,00,"Num Orc Loja","Num Orc Loja","Num Orc Loja","Numero Orcamento Loja    ","Numero Orcamento Loja    ","Numero Orcamento Loja    ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"ÅÄ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GT9","04","GT9_CLIENT","C",06,00,"Cliente     ","Cliente     ","Customer    ","Codigo do Cliente        ","Codigo del Cliente       ","Customer¥s Code          ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"áÄ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","001"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GT9","05","GT9_NOMCLI","C",40,00,"Nome Cliente","Nomb Cliente","Customer    ","Nome do Cliente          ","Nombre del Cliente       ","Customer¥s Name          ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","Posicione('SA1',1,xFilial('SA1')+M->GT9_CLIENT,'A1_NOME')                                                                       ","      ",01,"ö¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GT9","06","GT9_DTEMIS","D",08,00,"DT Emissao  ","Fch Emision ","Issue Date  ","Data da Emissao          ","Fecha de la Emision      ","Issue Date               ","@D                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","ddatabase                                                                                                                       ","      ",01,"í¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GT9","07","GT9_USUORC","C",25,00,"OrÁamentista","OrÁamentista","OrÁamentista","Usu. realizou o OrÁamento","Usu. realizou o OrÁamento","Usu. realizou o OrÁamento","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","cUserName                                                                                                                       ","      ",01,"ÅÄ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GT9","08","GT9_STATUS","C",01,00,"Situacao    ","Situacion   ","Status      ","Situacao do orÁamento    ","Situacao do orÁamento    ","Situacao do orÁamento    ","@!                                           ","Pertence('0123456')                                                                                                             ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'0'                                                                                                                             ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","0=Orc. Pendente;1=Pend. Financ.;2=Aprovado;3=Liberado;4=Cancelado;5=Em tratamento;6=Finalizado                                  ","0=Orc. Pendente;1=Pend. Financ.;2=Aprovado;3=Liberado;4=Cancelado;5=Em tratamento;6=Finalizado                                  ","0=Orc. Pendente;1=Pend. Financ.;2=Aprovado;3=Liberado;4=Cancelado;5=Em tratamento;6=Finalizado                                  ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)
	
	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf
	
	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])
	
	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
	
	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "GT9_NUMFAT"
aHelp := { " Numero do Orcamento no modulo de  ",;
" Faturamento (SCJ) ."}

cHelp := "GT9_NUMFAT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//HELP - "GT9_NUMLOJ"
aHelp := { " Numero do Orcamento no modulo   ",;
" SIGALOJA (SL1) ."}

cHelp := "GT9_NUMLOJ"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)



aRegs  := {}
AADD(aRegs,{"GTC","01","GTC_FILIAL","C",FWSizeFilial(),00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal del Sistema     ","System Branch            ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÄÄ"," "," "," ","N","V"," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","033"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTC","02","GTC_NUMFAT","C",06,00,"Num Orc Fat ","Num Orc Fat ","Num Orc Fat ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"ÅÄ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTC","03","GTC_CODPRO","C",15,00,"Codigo Prod.","Codigo Prod.","Codigo Prod.","Codigo do produto        ","Codigo do produto        ","Codigo do produto        ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"ÅÄ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","030"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTC","04","GTC_ITEM  ","C",03,00,"Item        ","Item        ","Item        ","Item                     ","Item                     ","Item                     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTC","05","GTC_DATHIS","D",08,00,"Data        ","Data        ","Data        ","Data do Historico        ","Data do Historico        ","Data do Historico        ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","dDataBase                                                                                                                       ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTC","06","GTC_DENREG","C",04,00,"Dente/Reg.  ","Diente/Reg. ","Tooth/Reg.  ","Dente/Reg.               ","Diente/Reg.              ","Tooth/Reg.               ","@!                                           ","Vazio() .OR. HS_SeekRet('B04','M->GTC_DENREG',1, .F., 'GTC_DESREG', 'B04_DESCRI')                                               ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","B04HSP",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTC","07","GTC_DESREG","C",50,00,"DescriÁ„o   ","Descripcion ","Description ","DescriÁ„o                ","Descripcion              ","Description              ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,HS_INIPADR('B04',1,GTC->GTC_DENREG,'B04_DESCRI'),'')                                                                ","      ",01,"ÑÄ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('B04',1,GTC->GTC_DENREG,'B04_DESCRI')                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTC","08","GTC_FADENT","C",05,00,"Face        ","Cara        ","Face        ","Face                     ","Cara                     ","Face                     ","@!                                           ","Vazio() .OR. HS_SeekRet('B09','M->GTC_FADENT',1, .F., 'GTC_FACDES', 'B09_FACDES')                                               ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","B09HSP",01,"ÑÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTC","09","GTC_FACDES","C",50,00,"DescriÁ„o   ","Descripcion ","Description ","DescriÁ„o                ","Descripcion              ","Description              ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,HS_INIPADR('B09',1,GTC->GTC_FADENT,'B09_FACDES'),'')                                                                 ","      ",01,"ÑÄ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('B09',1,GTC->GTC_FADENT,'B09_FACDES')                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTC","10","GTC_HISATE","C",150,00,"Hist.Atend. ","Hist.Atend. ","Hist.Atend. ","HistÛrico Atendimento    ","HistÛrico Atendimento    ","HistÛrico Atendimento    ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ÑÄ"," "," "," ","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)
	
	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf
	
	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])
	
	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
	
	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "GTC_DENREG"
aHelp := { " Informe o Dente/Regiao do paciente"}

cHelp := "GTC_DENREG"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTC_FADENT"
aHelp := { " Informe a Face do dente"}

cHelp := "GTC_FADENT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTC_HISATE"
aHelp := { " Informe a descriÁ„o do historico ",;
"de atendimento/ObservaÁ„o."}

cHelp := "GTC_HISATE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


aRegs  := {}
AADD(aRegs,{"GTD","01","GTD_FILIAL","C",FWSizeFilial(),00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal del Sistema     ","System Branch            ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÄÄ"," "," "," ","N","V"," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","033"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTD","02","GTD_REGATE","C",06,00,"Reg Atendim.","Reg Atendim.","Reg Atendim.","CÛdigo do Atendimento    ","CÛdigo do Atendimento    ","CÛdigo do Atendimento    ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"ÅÄ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTD","03","GTD_ITEM  ","C",03,00,"Item        ","Item        ","Item        ","Item                     ","Item                     ","Item                     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTD","04","GTD_HISATE","C",150,00,"Hist.Atend. ","Hist.Atend. ","Hist.Atend. ","HistÛrico Atendimento   ","HistÛrico Atendimento    ","HistÛrico Atendimento    ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ÑÄ"," "," "," ","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

AADD(aRegs,{"GTD","05","GTD_DENREG","C",04,00,"Dente/Reg.  ","Diente/Reg. ","Tooth/Reg.  ","Dente/Reg.               ","Diente/Reg.              ","Tooth/Reg.               ","@!                                           ","HS_SeekRet('B04','M->GTD_DENREG',1, .F., 'GTD_DESREG', 'B04_DESCRI')                                                            ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","B04HSP",01,"˛¿"," "," "," ","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTD","06","GTD_DESREG","C",50,00,"DescriÁ„o   ","Descripcion ","Description ","DescriÁ„o                ","Descripcion              ","Description              ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,HS_INIPADR('B04',1,GTD->GTD_DENREG,'B04_DESCRI'),'')                                                                 ","      ",01,"ÑÄ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('B04',1,GTD->GTD_DENREG,'B04_DESCRI')                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTD","07","GTD_FADENT","C",05,00,"Face        ","Cara        ","Face        ","Face                     ","Cara                     ","Face                     ","@!                                           ","HS_SeekRet('B09','M->GTD_FADENT',1, .F., 'GTD_FACDES', 'B09_FACDES')                                                            ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","B09HSP",01,"ÑÄ"," "," "," ","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTD","08","GTD_FACDES","C",50,00,"DescriÁ„o   ","Descripcion ","Description ","DescriÁ„o                ","Descripcion              ","Description              ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,HS_INIPADR('B09',1,GTD->GTD_FADENT,'B09_FACDES'), '')                                                                ","      ",01,"ÑÄ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('B09',1,GTD->GTD_FADENT,'B09_FACDES')                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTD","09","GTD_DATHIS","D",08,00,"Data        ","Data        ","Data        ","Data do Historico        ","Data do Historico        ","Data do Historico        ","@D                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","dDataBase                                                                                                                       ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTD","10","GTD_CODCFG","C",06,00,"Codigo Conf.","Codigo Conf.","Codigo Conf.","Codigo da ConfiguraÁ„o   ","Codigo da ConfiguraÁ„o   ","Codigo da ConfiguraÁ„o   ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"ˇ¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)
	
	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf
	
	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])
	
	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
	
	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "GTD_DENREG"
aHelp := { " Informe o Dente/Regiao do paciente"}

cHelp := "GTD_DENREG"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTD_FADENT"
aHelp := { " Informe a Face do dente"}

cHelp := "GTD_FADENT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTD_HISATE"
aHelp := { " Informe a descriÁ„o do historico ",;
"de atendimento/ObservaÁ„o."}

cHelp := "GTD_HISATE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


aRegs  := {}
AADD(aRegs,{"GTE","01","GTE_FILIAL","C",FWSizeFilial(),00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal del Sistema     ","System Branch            ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÄÄ"," "," "," ","N","V"," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","033"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTE","02","GTE_CODIGO","C",06,00,"Codigo      ","Codigo      ","Code        ","Codigo da ConfiguraÁ„o   ","Codigo da ConfiguraÁ„o   ","Codigo da ConfiguraÁ„o   ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","IIF(INCLUI, GETSXENUM('GTE','GTE_CODIGO',, 1),GTE->GTE_CODIGO)                                                                  ","      ",01,"ˇ¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTE","03","GTE_DESCRI","C",50,00,"DescriÁ„o   ","DescriÁ„o   ","DescriÁ„o   ","DescriÁ„o da ConfiguraÁ„o","DescriÁ„o da ConfiguraÁ„o","DescriÁ„o da ConfiguraÁ„o","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ˇ¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTE","04","GTE_IMAGEM","C",100,00,"Arquivo Img ","Arquivo Img ","Arquivo Img ","Arquivo da Imagem        ","Arquivo da Imagem        ","Arquivo da Imagem        ","                                             ","HS_M58EXIMG()                                                                                                                   ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","HSSDIR",01,"ˇ¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTE","05","GTE_ESPECI","C",02,00,"Cod. Espec. ","Cod. Espec. ","Cod. Espec. ","Especialidade            ","Especialidad             ","Specialty 1              ","@!                                           ","HS_VLDM58()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GFR001",01,"ÖÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTE","06","GTE_TELA  ","C",01,00,"Mod.Exi.Tela","Mod.Exi.Tela","Mod.Exi.Tela","Modo ExibiÁ„o na Tela    ","Modo ExibiÁ„o na Tela    ","Modo ExibiÁ„o na Tela    ","@!                                           ","Pertence('01')                                                                                                                  ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'1'                                                                                                                             ","      ",01,"ÖÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Horizontal;1=Vertical                                                                                                         ","0=Horizontal;1=Vertical                                                                                                         ","0=Horizontal;1=Vertical                                                                                                         ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTE","07","GTE_IDMARK","C",01,00,"Id. Selecao ","Id. Selecc. ","Sel. ID     ","Identificador de Selecao ","Identif.  de Seleccion   ","Selection ID             ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÑÄ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTE","08","GTE_TIPCFG","C",01,00,"Tipo Config ","Tipo Config ","Tipo Config ","Tipo da configuraÁ„o     ","Tipo da configuraÁ„o     ","Tipo da configuraÁ„o     ","@!                                           ","Pertence('01')                                                                                                                  ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","'0'                                                                                                                             ","      ",01,"ÖÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Geral;1=Odontograma                                                                                                           ","0=Geral;1=Odontograma                                                                                                           ","0=Geral;1=Odontograma                                                                                                           ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})


dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)
	
	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf
	
	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])
	
	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
	
	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "GTE_DESCRI"
aHelp := { " Informe a descriÁ„o da Config. "}

cHelp := "GTE_DESCRI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTE_TELA  "
aHelp := { " Informe como ser· a disposiÁ„o dos  ",;
		   " objetos na tela, horizontal para ",;
		   " imagem ao lado do grid, ou vertical ",;
		   " para imagem acima do grid." }

cHelp := "GTE_TELA  "
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//HELP - "GTE_ESPECI"
aHelp := { " Informe a especialidade da Config. "}

cHelp := "GTE_ESPECI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTE_IMAGEM"
aHelp := { " Informe o arquivo da imagem para ",;
			" utilizaÁ„o na configuraÁ„o."}

cHelp := "GTE_IMAGEM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


aRegs  := {}
AADD(aRegs,{"GTF","01","GTF_FILIAL","C",FWSizeFilial(),00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal del Sistema     ","System Branch            ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÄÄ"," "," "," ","N","V"," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","033"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTF","02","GTF_ITEM  ","C",03,00,"Item        ","Item        ","Item        ","Item                     ","Item                     ","Item                     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTF","03","GTF_CODCFG","C",06,00,"Codigo Conf.","Codigo Conf.","Codigo Conf.","Codigo da ConfiguraÁ„o   ","Codigo da ConfiguraÁ„o   ","Codigo da ConfiguraÁ„o   ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                 ","      ",01,"ˇ¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTF","04","GTF_CXSUP1","N",04,00,"Coord X Sup1","Coord X Sup1","Coord X Sup1","Coord. X Superior Esquerd","Coord. X Superior Esquerd","Coord. X Superior Esquerd","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTF","05","GTF_CYSUP1","N",04,00,"Coord Y Sup1","Coord Y Sup1","Coord Y Sup1","Coord. Y Superior Esquerd","Coord. Y Superior Esquerd","Coord. Y Superior Esquerd","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTF","06","GTF_CXSUP2","N",04,00,"Coord X Sup2","Coord X Sup2","Coord X Sup2","Coord. X Superior Direita","Coord. X Superior Direita","Coord. X Superior Direita","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTF","07","GTF_CYSUP2","N",04,00,"Coord Y Sup2","Coord Y Sup2","Coord Y Sup2","Coord. Y Superior Direita","Coord. Y Superior Direita","Coord. Y Superior Direita","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

AADD(aRegs,{"GTF","08","GTF_CXINF1","N",04,00,"Coord X Inf1","Coord X Inf1","Coord X Inf1","Coord. X Inferior Esquerd","Coord. X Inferior Esquerd","Coord. X Inferior Esquerd","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTF","09","GTF_CYINF1","N",04,00,"Coord Y Inf1","Coord Y Inf1","Coord Y Inf1","Coord. Y Inferior Esquerd","Coord. Y Inferior Esquerd","Coord. Y Inferior Esquerd","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTF","10","GTF_CXINF2","N",04,00,"Coord X Inf2","Coord X Inf2","Coord X Inf2","Coord. X Inferior Direita","Coord. X Inferior Direita","Coord. X Inferior Direita","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTF","11","GTF_CYINF2","N",04,00,"Coord Y Inf2","Coord Y Inf2","Coord Y Inf2","Coord. Y Inferior Direita","Coord. Y Inferior Direita","Coord. Y Inferior Direita","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

AADD(aRegs,{"GTF","12","GTF_DENREG","C",04,00,"Dente/Reg.  ","Diente/Reg. ","Tooth/Reg.  ","Dente/Reg.               ","Diente/Reg.              ","Tooth/Reg.               ","@!                                           ","HS_SeekRet('B04','M->GTF_DENREG',1, .F., 'GTF_DESREG', 'B04_DESCRI')                                                            ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","B04HSP",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTF","13","GTF_DESREG","C",50,00,"DescriÁ„o   ","Descripcion ","Description ","DescriÁ„o                ","Descripcion              ","Description              ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,HS_INIPADR('B04',1,GTF->GTF_DENREG,'B04_DESCRI'),'')                                                                 ","      ",01,"ÑÄ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('B04',1,GTF->GTF_DENREG,'B04_DESCRI')                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTF","14","GTF_FADENT","C",05,00,"Face        ","Cara        ","Face        ","Face                     ","Cara                     ","Face                     ","@!                                           ","HS_SeekRet('B09','M->GTF_FADENT',1, .F., 'GTF_FACDES', 'B09_FACDES')                                                            ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","B09HSP",01,"ÑÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTF","15","GTF_FACDES","C",50,00,"DescriÁ„o   ","Descripcion ","Description ","DescriÁ„o                ","Descripcion              ","Description              ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,HS_INIPADR('B09',1,GTF->GTF_FADENT,'B09_FACDES'),'')                                                                 ","      ",01,"ÑÄ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('B09',1,GTF->GTF_FADENT,'B09_FACDES')                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)
	
	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf
	
	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])
	
	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
	
	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i


//HELP - "GTF_DENREG"
aHelp := { " Informe o Dente/Regiao do paciente"}

cHelp := "GTF_DENREG"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTF_FADENT"
aHelp := { " Informe a Face do dente"}

cHelp := "GTF_FADENT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)




aRegs  := {}
AADD(aRegs,{"GTG","01","GTG_FILIAL","C",FWSizeFilial(),00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal del Sistema     ","System Branch            ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÄÄ"," "," "," ","N","V"," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","033"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTG","02","GTG_ITEM  ","C",03,00,"Item        ","Item        ","Item        ","Item                     ","Item                     ","Item                     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTG","03","GTG_CODCFG","C",06,00,"Codigo Conf.","Codigo Conf.","Codigo Conf.","Codigo da ConfiguraÁ„o   ","Codigo da ConfiguraÁ„o   ","Codigo da ConfiguraÁ„o   ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                 ","      ",01,"ˇ¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTG","04","GTG_CXSUP1","N",04,00,"Coord X Sup1","Coord X Sup1","Coord X Sup1","Coord. X Superior Esquerd","Coord. X Superior Esquerd","Coord. X Superior Esquerd","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTG","05","GTG_CYSUP1","N",04,00,"Coord Y Sup1","Coord Y Sup1","Coord Y Sup1","Coord. Y Superior Esquerd","Coord. Y Superior Esquerd","Coord. Y Superior Esquerd","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTG","06","GTG_CXSUP2","N",04,00,"Coord X Sup2","Coord X Sup2","Coord X Sup2","Coord. X Superior Direita","Coord. X Superior Direita","Coord. X Superior Direita","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTG","07","GTG_CYSUP2","N",04,00,"Coord Y Sup2","Coord Y Sup2","Coord Y Sup2","Coord. Y Superior Direita","Coord. Y Superior Direita","Coord. Y Superior Direita","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

AADD(aRegs,{"GTG","08","GTG_CXINF1","N",04,00,"Coord X Inf1","Coord X Inf1","Coord X Inf1","Coord. X Inferior Esquerd","Coord. X Inferior Esquerd","Coord. X Inferior Esquerd","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTG","09","GTG_CYINF1","N",04,00,"Coord Y Inf1","Coord Y Inf1","Coord Y Inf1","Coord. Y Inferior Esquerd","Coord. Y Inferior Esquerd","Coord. Y Inferior Esquerd","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTG","10","GTG_CXINF2","N",04,00,"Coord X Inf2","Coord X Inf2","Coord X Inf2","Coord. X Inferior Direita","Coord. X Inferior Direita","Coord. X Inferior Direita","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTG","11","GTG_CYINF2","N",04,00,"Coord Y Inf2","Coord Y Inf2","Coord Y Inf2","Coord. Y Inferior Direita","Coord. Y Inferior Direita","Coord. Y Inferior Direita","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

AADD(aRegs,{"GTG","12","GTG_CODIGO","C",06,00,"Codigo      ","Codigo      ","Codigo      ","CÛdigo                   ","CÛdigo                   ","CÛdigo                   ","@!                                           ","HS_SeekRet('GTI','M->GTG_CODIGO',1, .F., 'GTG_DESCRI', 'GTI_DESCRI')                                                            ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","GTI   ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTG","13","GTG_DESCRI","C",50,00,"DescriÁ„o   ","Descripcion ","Description ","DescriÁ„o                ","Descripcion              ","Description              ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,HS_INIPADR('GTI',1,GTG->GTG_CODIGO,'GTI_DESCRI'),'')                                                                 ","      ",01,"ÑÄ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('GTI',1,GTG->GTG_CODIGO,'GTI_DESCRI')                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)
	
	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf
	
	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])
	
	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
	
	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i


//HELP - "GTG_CODIGO"
aHelp := { " Informe o CÛdigo da regi„o"}

cHelp := "GTG_CODIGO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


aRegs  := {}
AADD(aRegs,{"GTH","01","GTH_FILIAL","C",FWSizeFilial(),00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal del Sistema     ","System Branch            ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÄÄ"," "," "," ","N","V"," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","033"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTH","02","GTH_REGATE","C",06,00,"Reg Atendim.","Reg Atendim.","Reg Atendim.","CÛdigo do Atendimento    ","CÛdigo do Atendimento    ","CÛdigo do Atendimento    ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"ÅÄ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTH","03","GTH_ITEM  ","C",03,00,"Item        ","Item        ","Item        ","Item                     ","Item                     ","Item                     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTH","04","GTH_HISATE","C",150,00,"Hist.Atend. ","Hist.Atend. ","Hist.Atend. ","HistÛrico Atendimento   ","HistÛrico Atendimento    ","HistÛrico Atendimento    ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ÑÄ"," "," "," ","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

AADD(aRegs,{"GTH","05","GTH_CODREG","C",06,00,"Codigo Regia","Codigo Regiao","Codigo Regiao","Regi„o                 ","Regi„o                   ","Regi„o                   ","@!                                           ","HS_SeekRet('GTI','M->GTH_CODREG',1, .F., 'GTH_DESREG', 'GTI_DESCRI')                                                            ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","GTI   ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTH","06","GTH_DESREG","C",50,00,"DescriÁ„o   ","Descripcion ","Description ","DescriÁ„o                ","Descripcion              ","Description              ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,HS_INIPADR('GTI',1,GTH->GTH_CODREG,'GTI_DESCRI'),'')                                                                 ","      ",01,"ÑÄ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('GTI',1,GTH->GTH_CODREG,'GTI_DESCRI')                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTH","07","GTH_DATHIS","D",08,00,"Data        ","Data        ","Data        ","Data do Historico        ","Data do Historico        ","Data do Historico        ","@D                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","dDataBase                                                                                                                       ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTH","08","GTH_CODCFG","C",06,00,"Codigo Conf.","Codigo Conf.","Codigo Conf.","Codigo da ConfiguraÁ„o   ","Codigo da ConfiguraÁ„o   ","Codigo da ConfiguraÁ„o   ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                 ","      ",01,"ˇ¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)
	
	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf
	
	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])
	
	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
	
	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "GTH_CODREG"
aHelp := { " Informe o codigo da Regiao"}

cHelp := "GTH_CODREG"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTH_HISATE"
aHelp := { " Informe a descriÁ„o do historico ",;
		"de atendimento/ObservaÁ„o."}

cHelp := "GTH_HISATE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
AADD(aRegs,{"GTI","01","GTI_FILIAL","C",FWSizeFilial(),00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal del sistema     ","System Branch            ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N"," "," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","033"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTI","02","GTI_CODIGO","C",06,00,"Cod. Regi„o ","Cod. Regi„o ","Cod. Regi„o ","Codigo da Regi„o         ","Codigo da Regi„o         ","Codigo da Regi„o         ","@!                                           ","ExistChav('GTI',M->GTI_CODIGO)                                                                                                  ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","IIF(INCLUI, GetSXENum('GTI', 'GTI_CODIGO',,1), GTI->GTI_CODIGO)                                                                 ","      ",01,"ˇ¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTI","03","GTI_DESCRI","C",50,00,"Descricao   ","Descripcion ","Description ","Descricao da Regi„o      ","Descricao da Regi„o      ","Descricao da Regi„o      ","@!                                           ","NaoVazio()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ˇ¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 	aAdd(aArqUpd, aRegs[i,1])
 EndIf

 dbSetOrder(2)
 lInclui := !DbSeek(aRegs[i, 3])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SX3", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i

//HELP - "GTI_DESCRI"
aHelp := { " Informe a descriÁ„o da regi„o ",;
 		   "da imagem."}

cHelp := "GTI_DESCRI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSIX  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSIX()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"GT9","1","GT9_FILIAL+GT9_NUMFAT+GT9_NUMLOJ                                                                                                                                ","Codigo do orcamento                                                   ","Codigo do orcamento                                                   ","Codigo do orcamento                                                   ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GT9","2","GT9_FILIAL+GT9_CLIENT                                                                                                                                           ","Codigo do cliente                                                     ","Codigo do cliente                                                     ","Codigo do cliente                                                     ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GTC","1","GTC_FILIAL+GTC_NUMFAT+GTC_CODPRO+GTC_ITEM                                                                                                                       ","Codigo do orcamento + Procedimento + Item                             ","Codigo do orcamento + Procedimento                                    ","Codigo do orcamento + Procedimento                                    ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GTD","1","GTD_FILIAL+GTD_REGATE+GTD_ITEM                                                                                                                                  ","Registro de Atendimento                                               ","Registro de Atendimento                                               ","Registro de Atendimento                                               ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GTE","1","GTE_FILIAL+GTE_CODIGO                                                                                                                                           ","Codigo ConfiguraÁ„o                                                   ","Codigo ConfiguraÁ„o                                                   ","Codigo ConfiguraÁ„o                                                   ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GTF","1","GTF_FILIAL+GTF_CODCFG+GTF_ITEM                                                                                                                                  ","Codigo ConfiguraÁ„o + Item                                            ","Codigo ConfiguraÁ„o + Item                                            ","Codigo ConfiguraÁ„o + Item                                            ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GTG","1","GTG_FILIAL+GTG_CODCFG+GTG_ITEM                                                                                                                                  ","Codigo ConfiguraÁ„o + Item                                            ","Codigo ConfiguraÁ„o + Item                                            ","Codigo ConfiguraÁ„o + Item                                            ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GTH","1","GTH_FILIAL+GTH_REGATE+GTH_ITEM                                                                                                                                  ","Registro de Atendimento                                               ","Registro de Atendimento                                               ","Registro de Atendimento                                               ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GTI","1","GTI_FILIAL+GTI_CODIGO                                                                                                                                           ","Codigo Regi„o                                                         ","Codigo Regi„o                                                         ","Codigo Regi„o                                                         ","S","                                                                                                                                                                ","          ","S"})


dbSelectArea("SIX")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 	aAdd(aArqUpd, aRegs[i,1])
 EndIf

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2])
 If !lInclui
  TcInternal(60,RetSqlName(aRegs[i, 1]) + "|" + RetSqlName(aRegs[i, 1]) + aRegs[i, 2])
 Endif

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SIX", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i


RestArea(aArea)
Return('SIX : ' + cTexto  + CHR(13) + CHR(10))


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX1  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Verifica as perguntas incluindo-as caso nao existam        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Uso Generico.                                              ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSX1()
Local aArea 			:= GetArea()
Local aRegs 			:= {}
Local i	  					:= 0
Local j     			:= 0
Local lInclui		:= .F.
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local cTexto      := ''

// Cria grupo de perguntas HSPM57
cPerg 									:= PADR("HSPM57", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Setor ?                       ","Sector ?                      ","Sector ?                      ","mv_ch1","C",02,00,00,"G","HS_VldCSet(mv_par01,NIL,'J','Prontuario Clinicas')    ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   "," ","S  ","              ","                                        ","      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor," Informe o setor para o atendimento")
    ENDIF
    PutSX1Help("P."+alltrim(cPerg)+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next 

// Cria grupo de perguntas HSPM58
cPerg 									:= PADR("HSPM58", Len(SX1->X1_GRUPO))
aRegs 									:= {}
//AADD(aRegs,{cPerg,"01","Setor ?                       ","Sector ?                      ","Sector ?                      ","mv_ch1","C",02,00,00,"G","HS_VldCSet(mv_par01,NIL,'J','Prontuario Clinicas')    ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   "," ","S  ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"01","Tipo de ConfiguraÁ„o ?        ","Tipo de ConfiguraÁ„o ?        ","Tipo de ConfiguraÁ„o ?        ","mv_ch1","N",01,00,00,"C","                                                      ","mv_par01       ","Geral          ","Geral          ","Geral          ","                                                            ","               ","Odontograma    ","Odontograma    ","Odontograma    ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   "," ","S  ","              ","                                        ","      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor," Informe o tipo de configuraÁ„o.")
    ENDIF
    PutSX1Help("P."+alltrim(cPerg)+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next


RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSXB  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSXB()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"B04HSP","1","01","DB","Dentes/Regiıes      ","Dientes/Regiones    ","Teeth/Region        ","B04                                                                                                                                                                                                                                                       ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"B04HSP","2","01","01","CÛdigo              ","Codigo              ","Code                ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"B04HSP","2","02","02","DescriÁ„o           ","Descripcion         ","Description         ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"B04HSP","4","01","01","CÛdigo              ","Codigo              ","Code                ","B04->B04_CODIGO                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"B04HSP","4","01","02","DescriÁ„o           ","Descripcion         ","Description         ","B04->B04_DESCRI                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"B04HSP","4","02","03","CÛdigo              ","Codigo              ","Code                ","B04->B04_CODIGO                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"B04HSP","4","02","04","DescriÁ„o           ","Descripcion         ","Description         ","B04->B04_DESCRI                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"B04HSP","5","01","  ","                    ","                    ","                    ","B04->B04_CODIGO                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
//AADD(aRegs,{"B04HSP","6","01","  ","                    ","                    ","                    ","@#HSPFILREG()                                                                                                                                                                                                                                             ","                                                                                                                                                                                                                                                          "})

dbSelectArea("SXB")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2] + aRegs[i, 3] + aRegs[i, 4])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SXB", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i 


aRegs  := {}
AADD(aRegs,{"B09HSP","1","01","DB","Faces               ","Faces               ","Faces               ","B09                                                                                                                                                                                                                                                       ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"B09HSP","2","01","01","CÛdigo              ","Codigo              ","Code                ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"B09HSP","2","02","02","DescriÁ„o           ","Descripcion         ","Description         ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"B09HSP","4","01","01","CÛdigo              ","Codigo              ","Code                ","B09->B09_FADENT                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"B09HSP","4","01","02","DescriÁ„o           ","Descripcion         ","Description         ","B09->B09_FACDES                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"B09HSP","4","02","03","CÛdigo              ","Codigo              ","Code                ","B09->B09_FADENT                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"B09HSP","4","02","04","DescriÁ„o           ","Descripcion         ","Description         ","B09->B09_FACDES                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"B09HSP","5","01","  ","                    ","                    ","                    ","B09->B09_FADENT                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
//AADD(aRegs,{"B04HSP","6","01","  ","                    ","                    ","                    ","@#HSPFILREG()                                                                                                                                                                                                                                             ","                                                                                                                                                                                                                                                          "})

dbSelectArea("SXB")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2] + aRegs[i, 3] + aRegs[i, 4])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SXB", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i

aRegs  := {}
AADD(aRegs,{"GTI   ","1","01","DB","Regi„o              ","Regi„o              ","Regi„o              ","GTI                                                                                                                                                                                                                                                       ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GTI   ","2","01","01","Codigo d Regi„o     ","Codigo d Regi„o     ","Codigo d Regi„o     ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GTI   ","4","01","01","CODIGO              ","CODIGO              ","CODE                ","GTI_CODIGO                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GTI   ","4","01","02","DESCRICAO           ","DESCRIPCION         ","DESCRIPTION         ","GTI_DESCRI                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GTI   ","5","01","  ","                    ","                    ","                    ","GTI->GTI_CODIGO                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})

dbSelectArea("SXB")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2] + aRegs[i, 3] + aRegs[i, 4])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SXB", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i

RestArea(aArea)
Return('SXB : ' + cTexto  + CHR(13) + CHR(10))