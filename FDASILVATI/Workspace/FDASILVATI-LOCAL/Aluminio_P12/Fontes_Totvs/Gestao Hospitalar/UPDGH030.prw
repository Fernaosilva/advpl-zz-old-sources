#INCLUDE "protheus.ch"
#INCLUDE "UPDGHPAD.ch"
                      
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ UPDGH030()≥ Autor ≥ Saude                 ≥ Data ≥ 01/04/11 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Atualizacao das tabelas do GH               				   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Gestao Hospitalar                                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Nenhum                                                      ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/


User Function UPDGH030()
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Inicializa variaveis                                                       |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

Local nOpca			:= 0
Local aSays			:= {}, aButtons := {}   
Local aRecnoSM0		:= {}  
Local lOpen			:= .F.  
Private nModulo		:= 51 // modulo SIGAHSP
Private cMessage
Private aArqUpd		:= {}
Private aREOPEN		:= {} 
Private oMainWnd 
Private cCadastro	:= STR0001 // "Compatibilizador de Dicion·rios x Banco de dados"
Private cCompat		:= "UPDGH030"
Private cFnc      := "00000023108/2011"
Private cRef      := "PadronizaÁ„o ClÌnicas"
Set Dele On      


//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Monta texto para janela de processamento                                   ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
aadd(aSays,STR0002)  //"Esta rotina ir· efetuar a compatibilizaÁ„o dos dicion·rios e banco de dados,"
aadd(aSays,STR0003)//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,STR0004 + cRef)  //"   ReferÍncia: "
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
	If  Aviso(STR0006, STR0007, {STR0041,STR0042}) == 1 // "Sim" ### "N„o"
          Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0008,STR0009,.F.)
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
Local cMask     	:= STR0043 + " (*.TXT) |*.txt|" // "Arquivos Texto"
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
			RpcSetEnv(  SM0->M0_CODIGO, SM0->M0_CODFIL)
			
 			nModulo := 51 // modulo SIGAHSP
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0025 + aRecnoSM0[nI][2]//"Grupo Empresa: "

			ProcRegua(8)
            

			If  SM0->M0_CODIGO <> cCodigo   //SÛ ir· executar manutenÁ„o no SX se For Grupo Empresas Diferentes
			
				Begin Transaction
			    
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥Atualiza o dicionario de perguntas.≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				IncProc("Analisando Dicionario de Perguntas...")
				cTexto += GeraSX1()			
			
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥Atualiza o dicionario de dados.≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ	
				
				IncProc("Analisando Tabelas...")
				cTexto += GeraSX2()                                  
				
				IncProc(STR0013) //"Analisando Dicionario de Dados..."				
				cTexto += GeraSX3()
				
				IncProc("Analisando arquivos de Ìndices.")
				cTexto += GeraSIX()
				
				IncProc("Analisando par‚metros.")
				cTexto += GeraSx6()
				
				IncProc("Analisando Consultas...")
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


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX2  ≥ Autor ≥ Saude                 ≥ Data ≥04/05/2011≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/   
Static Function GeraSX2()
Local aArea 		:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

AADD(aRegs,{"GTJ","                                        ","GTJ990  ","Relac Item Orcamento          ","Relac Item Orcamento          ","Relac Item Orcamento          ","                                        ","E","E","E",00," ","GTJ_FILIAL+GTJ_NUMORC+GTJ_ITEM                                                                                                                                                                                                                            ","S",51,"                                                                                                                                                                                                                                                              "})
AADD(aRegs,{"GTO","                                        ","GTO990  ","Hist Tratamento Clinica Geral ","Hist Tratamento Clinica Geral ","Hist Tratamento Clinica Geral ","                                        ","E","E","E",00," ","GTO_FILIAL+GTO_NUMFAT+GTO_CODPRO+GTO_ITEM                                                                                                                                                                                                                 ","S",51,"                                                                                                                                                                                                                                                              "})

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
±±≥Funáao    ≥ GeraSX3  ≥ Autor ≥ MICROSIGA             ≥ Data ≥26/04/2011≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSX3()
Local aArea		:= GetArea()
Local i      	:= 0
Local j      	:= 0
Local aHelp		:= {}
Local aHelpE	:= {}
Local aHelpI	:= {}
Local cHelp		:= ''
Local aRegs  	:= {}
Local cTexto 	:= ''
Local lInclui	:= .F. 

aRegs  := {}
AADD(aRegs,{"GTJ","01","GTJ_FILIAL","C",FWSizeFilial(),00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal del Sistema     ","System Branch            ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÄÄ"," "," "," ","N","V"," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","033"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","02","GTJ_NUMORC","C",06,00,"Num Orc Fat ","Num Orc Fat ","Num Orc Fat ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"ÅÄ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","03","GTJ_PRODUT","C",30,00,"Produto     ","Producto    ","Product     ","Codigo do Produto        ","Codigo del Producto      ","Code of Product          ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ÉÄ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","030"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","04","GTJ_DESPRO","C",30,00,"Descricao   ","Descricao   ","Descricao   ","Descricao Procedimento   ","Descricao Procedimento   ","Descricao Procedimento   ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ","If(!Inclui,HS_INIPADR('SB1',1,GTJ->GTJ_PRODUT,'B1_DESC'),'')                                                                    ","      ",01,"˛¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","05","GTJ_ITEM  ","C",02,00,"Item        ","Item        ","Item        ","Item do Orcamento        ","Item del Presupuesto     ","Budget Item              ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"êÄ"," "," "," ","S","V"," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","06","GTJ_PRIORI","C",06,00,"Prioridade  ","Prioridade  ","Prioridade  ","Prioridade ExecuÁ„o      ","Prioridade ExecuÁ„o      ","Prioridade ExecuÁ„o      ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",00,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "," ","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","07","GTJ_STATUS","C",01,00,"Situacao    ","Situacion   ","Status      ","Situacao do procedimento ","Situacao do procedimento ","Situacao do orÁamento    ","@!                                           ","Pertence('01234')                                                                                                               ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'0'                                                                                                                             ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","0=Pendente;1=Realizado;2=Cancelado;3=Agendado;4=Em atendimento;5=Proc.Repetido                                                  ","0=Pendente;1=Realizado;2=Cancelado;3=Agendado;4=Em atendimento;5=Proc.Repetido                                                  ","0=Pendente;1=Realizado;2=Cancelado;3=Agendado;4=Em atendimento;5=Proc.Repetido                                                  ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","08","GTJ_MTVAGE","C",06,00,"Codigo Motiv","Codigo Motiv","Codigo Motiv","Codigo Motivo Cancelament","Codigo Motivo Cancelament","Codigo Motivo Cancelament","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ","                                                                                                                                ","      ",01,"ˇ¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","09","GTJ_DESMTV","C",40,00,"Descricao   ","Descricao   ","Descricao   ","Descricao Mot Cancelament","Descricao Mot Cancelament","Descricao Mot Cancelament","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ","If(!Inclui,HS_INIPADR('GT7',1,GTJ->GTJ_MTVAGE,'GT7_DESMTV'),'')                                                                 ","      ",01,"ˇ¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","10","GTJ_USRFOR","C",25,00,"Usuar. Forc ","Usuar. Forc ","Usuar. Forc ","Usuario ForÁou Cancelamen","Usuario ForÁou Cancelamen","Usuario ForÁou Cancelamen","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","11","GTJ_GERSOL","C",01,00,"Gera Solicit","Gera Solicit","Gera Solicit","Gera SolicitaÁ„o         ","Gera SolicitaÁ„o         ","Gera SolicitaÁ„o         ","@!                                           ","Pertence('012')                                                                                                                 ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'0'                                                                                                                             ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","12","GTJ_IDMARC","C",02,00,"Id. Marca   ","Id. Marca   ","Id. Marca   ","Identif. Reg. Marcado    ","Identif. Reg. Marcado    ","Identif. Reg. Marcado    ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"îA"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","13","GTJ_NUMTIT","C",09,00,"Nr Titulo   ","Nr Titulo   ","Nr Titulo   ","Numero Titulo Gerado     ","Numero Titulo Gerado     ","Numero Titulo Gerado     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","018"," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","14","GTJ_DENREG","C",04,00,"Dente/Reg.  ","Diente/Reg. ","Tooth/Reg.  ","Dente/Reg.               ","Diente/Reg.              ","Tooth/Reg.               ","@!                                           ","Vazio() .OR. HS_SeekRet('B04','M->GTJ_DENREG',1, .F., 'GTJ_DESREG', 'B04_DESCRI')                                               ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","B04HSP",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","15","GTJ_DESREG","C",50,00,"DescriÁ„o   ","Descripcion ","Description ","DescriÁ„o                ","Descripcion              ","Description              ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,HS_INIPADR('B04',1,GTJ->GTJ_DENREG,'B04_DESCRI'),'')                                                                ","      ",01,"˛¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('B04',1,GTJ->GTJ_DENREG,'B04_DESCRI')                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","16","GTJ_FADENT","C",05,00,"Face        ","Cara        ","Face        ","Face                     ","Cara                     ","Face                     ","@!                                           ","Vazio() .OR. HS_SeekRet('B09','M->GTJ_FADENT',1, .F., 'GTJ_FACDES', 'B09_FACDES')                                               ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","B09HSP",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","17","GTJ_FACDES","C",50,00,"DescriÁ„o   ","Descripcion ","Description ","DescriÁ„o                ","Descripcion              ","Description              ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,HS_INIPADR('B09',1,GTJ->GTJ_FADENT,'B09_FACDES'),'')                                                                 ","      ",01,"˛¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('B09',1,GTJ->GTJ_FADENT,'B09_FACDES')                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","18","GTJ_PROPAI","C",30,00,"Cod. Trat.  ","Cod. Trat.  ","Cod. Trat.  ","Procedimento/Produto Pai ","Procedimento/Produto Pai ","Procedimento/Produto Pai ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                 ","      ",01,"˛A"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","19","GTJ_DPROPA","C",30,00,"Desc. Tratam","Desc. Tratam","Desc. Tratam","Descricao Tratamento     ","Descricao Tratamento     ","Descricao Tratamento     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_INIPADR('SB1', 1, GTJ->GTJ_PROPAI, 'B1_DESC',, .F.)                                                                          ","      ",01,"˛A"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('SB1', 1, GTJ->GTJ_PROPAI, 'B1_DESC',, .F.)                          ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","20","GTJ_ITEPAI","C",02,00,"Item Pai    ","Item Pai    ","Item Pai    ","Item Pai                 ","Item                     ","Item                     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","21","GTJ_DTEXEC","D",08,00,"Dt ExecuÁ„o ","Dt ExecuÁ„o ","Dt ExecuÁ„o ","Data de execuÁ„o proced  ","Data de execuÁ„o proced  ","Data de execuÁ„o proced  ","@D                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                 ","      ",01,"˛A"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTJ","22","GTJ_SESSAO","C",02,00,"Nro. Sessao ","Nro. Sessao ","Nro. Sessao ","Nro da sessao do proced. ","Nro da sessao do proced. ","Nro da sessao do proced. ","99                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛A"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               "})
AADD(aRegs,{"GTJ","23","GTJ_DATFOR","D",08,00,"Dt Orc Forc ","Dt Orc Forc ","Dt Orc Forc ","Data Inc OrÁamen. Forcado","Data Inc OrÁamen. Forcado","Data Inc OrÁamen. Forcado","@D                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÑÄ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               "})
AADD(aRegs,{"GTJ","24","GTJ_HORFOR","C",08,00,"Hr Orc Forc ","Hr Orc Forc ","Hr Orc Forc ","Hora Inc OrÁamen. Forcado","Hora Inc OrÁamen. Forcado","Hora Inc OrÁamen. Forcado","99:99:99                                     ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÑÄ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               "})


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

//HELP - "GTJ_NUMORC"
aHelp := { "N˙mero do orÁamento"}
cHelp := "GTJ_NUMORC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GTJ_PRODUT"
aHelp := { "CÛdigo do produto / procedimento"}
cHelp := "GTJ_PRODUT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GTJ_DESPRO"
aHelp := { "DescriÁ„o do produto/procedimento"}
cHelp := "GTJ_DESPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_ITEM"
aHelp := { "Indica  a sequÍncia do item no   ",; 
           " orÁamento"}
cHelp := "GTJ_ITEM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_PRIORI"
aHelp := { "Prioridade de execuÁ„o do procedi ",; 
           "mento no plano de tratamento"}
cHelp := "GTJ_PRIORI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_STATUS"
aHelp := { "Indica a situaÁ„o de execuÁ„o atual",; 
           "do procedimento no plano de trata  ",;
           "mento"}
cHelp := "GTJ_STATUS"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

//HELP - "GTJ_MTVAGE"
aHelp := { "Indica o motivo de cancelamento do ",; 
           "procedimento no plano de tratamento"}
cHelp := "GTJ_MTVAGE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)     

//HELP - "GTJ_DESMTV"
aHelp := { "DescriÁ„o do motivo de cancelamento",; 
           "do procedimento no plano de trata  ",;
           "mento"}
cHelp := "GTJ_DESMTV"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)   

//HELP - "GTJ_DESMTV"
aHelp := { "DescriÁ„o do motivo de cancelamento",; 
           "do procedimento no plano de trata  ",;
           "mento"}
cHelp := "GTJ_DESMTV"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GTJ_USRFOR"                              
aHelp := { "Usu·rio cancelou o procedimento no ",; 
           "plano de tratamento"}
cHelp := "GTJ_USRFOR"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GTJ_GERSOL"                              
aHelp := { "Usu·rio cancelou o procedimento no ",; 
           "plano de tratamento"}
cHelp := "GTJ_GERSOL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_IDMARC"
aHelp := { "Identifica o registro marcado"}
cHelp := "GTJ_IDMARC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_NUMTIT"      
aHelp := { "N˙mero do tÌtulo gerado no mÛdulo  ",; 
           "finaceiro / auditoria financeira   "}
cHelp := "GTJ_NUMTIT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_DENREG" 
aHelp := { "CÛdigo da regi„o do dente onde ser·",; 
           "executado o procedimento descrito  ",;
           "no plano de tratamento"}
cHelp := "GTJ_DENREG"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_DENREG" 
aHelp := { "CÛdigo da regi„o do dente onde ser·",; 
           "executado o procedimento descrito  ",;
           "no plano de tratamento"}
cHelp := "GTJ_DENREG"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_DESREG" 
aHelp := { "Descr. da regi„o do dente onde ser·",; 
           "executado o procedimento descrito  ",;
           "no plano de tratamento"}
cHelp := "GTJ_DESREG"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_FADENT" 
aHelp := { "CÛdigo da face do dente onde ser· ",; 
           "executado o procedimento descrito ",;
           "no plano de tratamento"}
cHelp := "GTJ_FADENT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_FACDES" 
aHelp := { "Descr. da face do dente onde ser· ",; 
           "executado o procedimento descrito ",;
           "no plano de tratamento"}
cHelp := "GTJ_FACDES"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_PROPAI" 
aHelp := { "CÛdigo do procedimento padr„o /   ",; 
           "tratamento"}
cHelp := "GTJ_PROPAI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_DPROPA" 
aHelp := { "DescriÁ„o do procedimento padr„o /",; 
           " tratamento"}
cHelp := "GTJ_DPROPA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_ITEPAI" 
aHelp := { "CÛdigo do procedimento padr„o /   ",; 
           " tratamento ao qual pertence o pro",;
           "cedimento "}
cHelp := "GTJ_ITEPAI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_DTEXEC" 
aHelp := { "Data de execuÁ„o do procedimento  "} 
cHelp := "GTJ_DTEXEC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_SESSAO" 
aHelp := { "Indica o n˙mero da sess„o na qual ",;
           "o procedimento dever· ser realizado"} 
cHelp := "GTJ_SESSAO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_DATFOR" 
aHelp := { "Data em que o procedimento foi    ",;
           "incluÌdo forÁadamente pelo usu·rio"} 
cHelp := "GTJ_DATFOR"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTJ_HORFOR" 
aHelp := { "Hora em que o procedimento foi    ",;
           "incluÌdo forÁadamente pelo usu·rio"} 
cHelp := "GTJ_HORFOR"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


aRegs  := {}
AADD(aRegs,{"GFR","13","GFR_PRIORI","C",06,00,"Prioridade  ","Prioridade  ","Prioridade  ","Prioridade ExecuÁ„o      ","Prioridade ExecuÁ„o      ","Prioridade ExecuÁ„o      ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               "})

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

//HELP - "GFR_PRIORI"
aHelp := { "Prioridade de execuÁ„o da   ",;
           "especialidade"}
cHelp := "GFR_PRIORI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
AADD(aRegs,{"GTO","01","GTO_FILIAL","C",FWSizeFilial(),00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal del Sistema     ","System Branch            ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÄÄ"," "," "," ","N","V"," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","033"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTO","02","GTO_NUMFAT","C",06,00,"Num Orc Fat ","Num Orc Fat ","Num Orc Fat ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"ÅÄ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTO","03","GTO_CODPRO","C",15,00,"Codigo Prod.","Codigo Prod.","Codigo Prod.","Codigo do produto        ","Codigo do produto        ","Codigo do produto        ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"ÅÄ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","030"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTO","04","GTO_ITEM  ","C",03,00,"Item        ","Item        ","Item        ","Item                     ","Item                     ","Item                     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTO","05","GTO_DATHIS","D",08,00,"Data        ","Data        ","Data        ","Data do Historico        ","Data do Historico        ","Data do Historico        ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","dDataBase                                                                                                                       ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTO","06","GTO_CODREG","C",06,00,"Codigo Regia","Codigo Regiao","Codigo Regiao","Regi„o                 ","Regi„o                   ","Regi„o                   ","@!                                           ","HS_SeekRet('GTI','M->GTO_CODREG',1, .F., 'GTO_DESREG', 'GTI_DESCRI')                                                            ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","GTI   ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTO","07","GTO_DESREG","C",50,00,"DescriÁ„o   ","Descripcion ","Description ","DescriÁ„o                ","Descripcion              ","Description              ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,HS_INIPADR('GTI',1,GTO->GTO_CODREG,'GTI_DESCRI'),'')                                                                 ","      ",01,"ÑÄ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('GTI',1,GTO->GTO_CODREG,'GTI_DESCRI')                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTO","08","GTO_HISATE","C",150,00,"Hist.Atend. ","Hist.Atend. ","Hist.Atend. ","HistÛrico Atendimento    ","HistÛrico Atendimento    ","HistÛrico Atendimento    ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ÑÄ"," "," "," ","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTO","09","GTO_ITEMOR","C",02,00,"Item Orc    ","Item Orc     ","Item Orc     ","Item do Orcamento        ","Item del Presupuesto     ","Budget Item              ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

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

//HELP - "GTO_NUMFAT"
aHelp := { "N˙mero do orÁamento/fatura       "}
cHelp := "GTO_NUMFAT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

//HELP - "GTO_CODPRO"
aHelp := { "CÛdigo do produto / procedimento "}
cHelp := "GTO_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

//HELP - "GTO_ITEM  "
aHelp := { "Indica  a sequÍncia do item no   ",; 
           "histÛrico"}
cHelp := "GTO_ITEM  "
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTO_DATHIS"
aHelp := { "Data do histÛrico de atendimento "}
cHelp := "GTO_DATHIS"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GTO_DATHIS"
aHelp := { "Data do histÛrico de atendimento "}
cHelp := "GTO_DATHIS"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GTO_CODREG"
aHelp := { "CÛdigo da regi„o selecionada para",;
           "inclus„o de histÛrico            "}
cHelp := "GTO_CODREG"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTO_DESREG"
aHelp := { "DescriÁ„o da regi„o selecionada  ",;
           "para inclus„o de histÛrico       "}
cHelp := "GTO_DESREG"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GTO_HISATE"
aHelp := { "DescriÁ„o do histÛrico de        ",;
           "atendimento                      "}
cHelp := "GTO_HISATE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GTO_ITEMOR"
aHelp := { "N˙mero do item no orÁamento      "}
cHelp := "GTO_ITEMOR"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  



aRegs  := {}
AADD(aRegs,{"GT9","11","GT9_USRFOR","C",25,00,"Usuar. Autor","Usuar. Autor","Usuar. Autor","Usuario Autor. Agendament","Usuario Autor. Agendament","Usuario Autor. Agendament","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GT9","12","GT9_MTVAGE","C",06,00,"Codigo Motiv","Codigo Motiv","Codigo Motiv","Codigo Motivo Agendamento","Codigo Motivo Agendamento","Codigo Motivo Agendamento","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GT9","13","GT9_DESMTV","C",40,00,"Descricao   ","Descricao   ","Descricao   ","Descricao Mot Agendamento","Descricao Mot Agendamento","Descricao Mot Agendamento","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ","If(!Inclui,HS_INIPADR('GT7',1,GT9->GT9_MTVAGE,'GT7_DESMTV'),'')                                                                 ","      ",01,"˛¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GT9","14","GT9_NRCONT","C",15,00,"Numero Contr","Numero Contr","Numero Contr","Numero do Contrato       ","Numero do Contrato       ","Numero do Contrato       ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GT9","15","GT9_VIGINI","D",08,00,"Vigencia Ini","Vigencia Ini","Vigencia Ini","Data VigÍncia Inic. Trat.","Data VigÍncia Inic. Trat.","Data VigÍncia Inic. Trat.","@D                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","dDataBase                                                                                                                       ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GT9","16","GT9_VIGFIN","D",08,00,"Vigencia Fin","Vigencia Fin","Vigencia Fin","Data VigÍncia Final Trat.","Data VigÍncia Final Trat.","Data VigÍncia Final Trat.","@D                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","dDataBase                                                                                                                       ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GT9","17","GT9_REGGER","C",06,00,"Prontuario  ","Prontuario  ","Patient     ","Prontuario do paciente   ","Prontuario del paciente  ","Patient File             ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GT9","18","GT9_NOMPAC","C",45,00,"Nome Pacient","Nome Pacient","Nome Pacient","Nome do Paciente         ","Nombre del Paciente      ","Patient¥s Name           ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ","Posicione('GBH',1,xFilial('GBH')+M->GT9_REGGER,'GBH_NOME')                                                                      ","      ",01,"˛¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GT9","19","GT9_QTDREP","N",02,00,"Qtd. Repet. ","Qtd. Repet. ","Qtd. Repet. ","Qtd. de Proced. Repetidos","Qtd. de Proced. Repetidos","Qtd. de Proced. Repetidos","99                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","0                                                                                                                               ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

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

//HELP - "GT9_USRFOR"
aHelp := { "Usu·rio que incluiu novo orÁamento ",; 
           "para um tratamento em execuÁ„o     "}
cHelp := "GT9_USRFOR"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)   

//HELP - "GT9_MTVAGE"
aHelp := { "CÛdigo do motivo para inclus„o de  ",; 
           "novo orÁamento para um tratamento  ",;
           "em execuÁ„o                        "}
cHelp := "GT9_MTVAGE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)   

//HELP - "GT9_DESMTV"
aHelp := { "DescriÁ„o do motivo para inclus„o  ",; 
           "de novo orÁamento para um tratamento",;
           "em execuÁ„o                        "}
cHelp := "GT9_DESMTV"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GT9_NRCONT"
aHelp := { "N˙mero do contrato"}
cHelp := "GT9_NRCONT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GT9_VIGINI"
aHelp := { "Data inicial da vigÍncia do        ",;
           "tratamento                         "}
cHelp := "GT9_VIGINI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GT9_VIGFIN"
aHelp := { "Data final da vigÍncia do          ",;
           "tratamento                         "}
cHelp := "GT9_VIGINI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GT9_REGGER"
aHelp := { "N˙mero do prontu·rio do paciente   "}
cHelp := "GT9_REGGER"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GT9_NOMPAC"
aHelp := { "Nome do prontu·rio do paciente     "}
cHelp := "GT9_NOMPAC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GT9_QTDREP"
aHelp := { "Quantidade m·xima de repetiÁ„o de  ",;
           " procedimentos que ser„o permitidas",;
           "por orÁamento                      "}
cHelp := "GT9_QTDREP"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


aRegs  := {}
AADD(aRegs,{"GM8","59","GM8_MTVCLI","C",06,00,"Codigo Motiv","Codigo Motiv","Codigo Motiv","Codigo Motivo Agendamento","Codigo Motivo Agendamento","Codigo Motivo Agendamento","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ","                                                                                                                                ","      ",01,"ˇ¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GM8","60","GM8_DSMCLI","C",40,00,"Descr Motiv ","Descr Motiv ","Descr Motiv ","Descricao Mot Agendamento","Descricao Mot Agendamento","Descricao Mot Agendamento","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ","HS_IniPadr('GT7', 1, GM8->GM8_MTVCLI, 'GT7_DESMTV',, .F.)                                                                       ","      ",01,"ˇ¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GT7', 1, GM8->GM8_MTVCLI, 'GT7_DESMTV',, .F.)                       ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GM8","61","GM8_USRFOR","C",25,00,"Usuar. Forc ","Usuar. Forc ","Usuar. Forc ","Usuario ForÁou Agendament","Usuario ForÁou Agendament","Usuario ForÁou Agendament","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","1","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GM8","62","GM8_NUMORC","C",06,00,"Num Orc Fat ","Num Orc Fat ","Num Orc Fat ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"ÅÄ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GM8","63","GM8_ITEORC","C",02,00,"Item Orcam  ","Item Orcam  ","Item Orcam  ","Item do Orcamento        ","Item del Presupuesto     ","Budget Item              ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"êÄ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GM8","64","GM8_SOLMAT","C",06,00,"Solic. mater","Solic. mater","Solic. mater","Solicit. material","Solicit. material","Solicit. material","999999","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",01,"˛A","","","","N","A","R","","","","","","","","","","","N","","","N","N","N",""})
AADD(aRegs,{"GM8","65","GM8_ORIPAC","C",06,00,"Origem      ","Origen      ","Origin      ","Origem do paciente       ","Origen del paciente      ","Patient Origin           ","@!                                           ","IIf(FUNNAME() == 'HSPAHM54',HSPM54ConsFil(),)                                                                                   ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GD0   ",01,"˛A"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","1","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N",""})
AADD(aRegs,{"GM8","66","GM8_DORIPA","C",30,00,"Descricao   ","Descripcion ","Description ","Descricao origem paciente","Descrip. origen paciente ","Patient orig. description","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_IniPadr('GD0', 1, GM8->GM8_ORIPAC, 'GD0_DORIPA')                                                                             ","      ",01,"˛A"," "," "," ","N","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GD0', 1, GM8->GM8_ORIPAC, 'GD0_DORIPA')                             ","   ","1","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N",""})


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


//HELP - "GM8_MTVCLI"
aHelp := { "CÛdigo do motivo do agendamento    ",;
           "forÁado pelo usu·rio (quando h·    ",;
           "crÌtica de agendamento para o      ",;
           "paciente)                          "}
cHelp := "GM8_MTVCLI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GM8_DSMCLI"
aHelp := { "DescriÁ„o do motivo do agendamento ",;
           "forÁado pelo usu·rio (quando h·    ",;
           "crÌtica de agendamento para o      ",;
           "paciente)                          "}
cHelp := "GM8_DSMCLI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GM8_USRFOR"
aHelp := { "Usu·rio que forÁou o agendamento do ",;
           "procedimento                        "}
cHelp := "GM8_USRFOR"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GM8_NUMORC"
aHelp := { "N˙mero do orÁamento no faturamento  ",;
           "(Agendado a partir do plano de trata",;
           "mento)                              "}
cHelp := "GM8_NUMORC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GM8_ITEORC"
aHelp := { "N˙mero do item no orÁamento         ",;
           "(Agendado a partir do plano de trata",;
           "mento)                              "}
cHelp := "GM8_ITEORC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GM8_SOLMAT"
aHelp := { " Solicita material"}
cHelp := "GAI_CODAGE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//HELP - "GM8_ORIPAC"
aHelp := { " Informe a origem do paciente"} 
cHelp := "GM8_ORIPAC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GM8_DORIPA" 
aHelp := { " Informa a descriÁ„o da      ",;
			"origem do paciente"} 
cHelp := "GM8_DORIPA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)     





aRegs  := {}
AADD(aRegs,{"GO4","05","GO4_NUMORC","C",06,00,"Num Orc Fat ","Num Orc Fat ","Num Orc Fat ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GO4","06","GO4_ITEORC","C",02,00,"Item Orcam  ","Item Orcam  ","Item Orcam  ","Item do Orcamento        ","Item del Presupuesto     ","Budget Item              ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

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

//HELP - "GO4_NUMORC"
aHelp := { "N˙mero do orÁamento no faturamento  ",;
           "(Agendado a partir do plano de trata",;
           "mento)                              "}
cHelp := "GO4_NUMORC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GO4_ITEORC"
aHelp := { "N˙mero do item no orÁamento         ",;
           "(Agendado a partir do plano de trata",;
           "mento)                              "}
cHelp := "GO4_ITEORC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
AADD(aRegs,{"GD5","62","GD5_NUMORC","C",06,00,"Num Orc Fat ","Num Orc Fat ","Num Orc Fat ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GD5","63","GD5_ITEORC","C",02,00,"Item Orcam  ","Item Orcam  ","Item Orcam  ","Item do Orcamento        ","Item del Presupuesto     ","Budget Item              ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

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

//HELP - "GD5_NUMORC"
aHelp := { "N˙mero do orÁamento no faturamento  "}
cHelp := "GD5_NUMORC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GD5_ITEORC"
aHelp := { "N˙mero do item no orÁamento         "}
cHelp := "GD5_ITEORC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
AADD(aRegs,{"GD7","A1","GD7_NUMORC","C",06,00,"Num Orc Fat ","Num Orc Fat ","Num Orc Fat ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GD7","A2","GD7_ITEORC","C",02,00,"Item Orcam  ","Item Orcam  ","Item Orcam  ","Item do Orcamento        ","Item del Presupuesto     ","Budget Item              ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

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

//HELP - "GD7_NUMORC"
aHelp := { "N˙mero do orÁamento no faturamento  "}
cHelp := "GD7_NUMORC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GD7_ITEORC"
aHelp := { "N˙mero do item no orÁamento         "}
cHelp := "GD7_ITEORC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

         
aRegs  := {}
AADD(aRegs,{"GBH","66","GBH_CODFOR","C",06,00,"Cod Fornec  ","Cod Fornec  ","Cod Fornec  ","Codigo do fornecedor     ","Codigo do fornecedor     ","Codigo do fornecedor     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ","                                                                                                                                ","      ",01,"˛A"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","001"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GBH","67","GBH_CLIORI","C",06,00,"Cod. Cliente","Cod. Cliente","CustomerCode","Codigo do Cliente ","Codigo del Cliente ","Customer Code ","@! "," ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ"," "," ",01,"˛A"," "," "," ","N","V","R"," "," "," "," "," "," ","!INCLUI "," ","001","1","N"," "," ","N","N","N"," "})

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

//HELP - "GBH_CODFOR"
aHelp := { "CÛdigo do fornecedor (Para efeito   ",;
           "de contas  a pagar / devoluÁ„o      "}
cHelp := "GBH_CODFOR"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GBH_CLIORI"
aHelp := { "CÛdigo original de cliente do       ",;
           "paciente                            "}
cHelp := "GBH_CLIORI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


aRegs  := {}
AADD(aRegs,{"GEB","09","GEB_NUMORC","C",06,00,"Num Orc Fat ","Num Orc Fat ","Num Orc Fat ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GEB","10","GEB_ITEORC","C",02,00,"Item Orcam  ","Item Orcam  ","Item Orcam  ","Item do Orcamento        ","Item del Presupuesto     ","Budget Item              ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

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

//HELP - "GEB_NUMORC"
aHelp := { "N˙mero do orÁamento no faturamento  "}
cHelp := "GEB_NUMORC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GEB_ITEORC"
aHelp := { "N˙mero do item no orÁamento         "}
cHelp := "GEB_ITEORC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


aRegs  := {}
AADD(aRegs,{"GT7","06","GT7_ORISET","C",01,00,"Origem Setor","Origem Setor","Origem Setor","Origem Setor             ","Origem Setor             ","Origem Setor             ","                                             ","Pertence('12')                                                                                                                   ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ÑÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","1=Agendamento;2=RecepÁ„o                                                                                               ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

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


//HELP - GT7_ORISET
aHelp := { " Setor origem do motivo "}
cHelp := "GT7_ORISET"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)     
       

aRegs  := {}
AADD(aRegs,{"GTD","11","GTD_ORCGER","C",06,00,"Num Orc Fat ","Num Orc Fat ","Num Orc Fat ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTD","12","GTD_CODPRO","C",30,00,"Produto     ","Producto    ","Product     ","Codigo do Produto        ","Codigo del Producto      ","Code of Product          ","@!                                           ","HS_SeekRet('SB1', 'M->GTD_CODPRO', 1, .F., 'GTD_DESPRO', 'B1_DESC')                                                             ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","HSPSB1",01,"ÉÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","030"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTD","13","GTD_DESPRO","C",30,00,"Desc Proced.","Desc Proced.","Desc Proced.","Descricao do Procedimento","Descripcion Procedim.    ","Procedure Description    ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,HS_INIPADR('SB1',1,PadR(AllTrim(GTD->GTD_CODPRO), Len(SB1->B1_COD)),'B1_DESC'),'')                                   ","      ",01,"îÄ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('SB1',1,PadR(AllTrim(GTD->GTD_CODPRO), Len(SB1->B1_COD)),'B1_DESC')  ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTD","14","GTD_ITEMOR","C",02,00,"Item Orc    ","Item        ","Item        ","Item do Orcamento        ","Item del Presupuesto     ","Budget Item              ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})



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

//HELP - "GTD_ORCGER"
aHelp := { "N˙mero do orÁamento no faturamento  "}
cHelp := "GTD_ORCGER"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

//HELP - "GTD_CODPRO"
aHelp := { "CÛdigo do produto / procedimento    "}
cHelp := "GTD_ORCGER"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

//HELP - "GTD_DESPRO"
aHelp := { "DescriÁ„o do produto / procedimento "}
cHelp := "GTD_DESPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTD_ITEMOR"
aHelp := { "N˙mero do item no orÁamento         "}
cHelp := "GTD_ITEMOR"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  




aRegs  := {}
AADD(aRegs,{"GTH","09","GTH_ORCGER","C",06,00,"Num Orc Fat ","Num Orc Fat ","Num Orc Fat ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","Numero Orcamento Faturam ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTH","10","GTH_CODPRO","C",30,00,"Produto     ","Producto    ","Product     ","Codigo do Produto        ","Codigo del Producto      ","Code of Product          ","@!                                           ","HS_SeekRet('SB1', 'M->GTH_CODPRO', 1, .F., 'GTH_DESPRO', 'B1_DESC')                                                             ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","HSPSB1",01,"ÉÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","030"," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTH","11","GTH_DESPRO","C",30,00,"Desc Proced.","Desc Proced.","Desc Proced.","Descricao do Procedimento","Descripcion Procedim.    ","Procedure Description    ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,HS_INIPADR('SB1',1,PadR(AllTrim(GTH->GTH_CODPRO), Len(SB1->B1_COD)),'B1_DESC'),'')                                   ","      ",01,"îÄ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('SB1',1,PadR(AllTrim(GTH->GTH_CODPRO), Len(SB1->B1_COD)),'B1_DESC')  ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GTH","12","GTH_ITEMOR","C",02,00,"Item Orc    ","Item        ","Item        ","Item do Orcamento        ","Item del Presupuesto     ","Budget Item              ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})

//"GTH_ORCGER" "GTH_ITEM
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

//HELP - "GTH_ORCGER"
aHelp := { "N˙mero do orÁamento no faturamento  "}
cHelp := "GTH_ORCGER"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTH_CODPRO"
aHelp := { "CÛdigo do produto / procedimento    "}
cHelp := "GTH_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GTH_DESPRO"
aHelp := { "DescriÁ„o do produto / procedimento "}
cHelp := "GTH_DESPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

//HELP - "GTH_ITEMOR"
aHelp := { "N˙mero do item no orÁamento         "}
cHelp := "GTH_ITEMOR"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 


aRegs  := {}
AADD(aRegs,{"GBJ","69","GBJ_VVALPE","C",01,00,"Vis.Val. PE ","Vis.Val. PE ","Vis.Val. PE ","Vis Valores no Pront Eltr","Vis Valores no Pront Eltr","Vis Valores no Pront Eltr","@!                                           ","Pertence('01')                                                                                                                  ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'1'                                                                                                                             ","      ",01,"ÑÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","0=No;1=Si                                                                                                                       ","0=No;1=Yes                                                                                                                      ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
AADD(aRegs,{"GBJ","70","GBJ_VISPLT","C",01,00,"Vis Trat Fin","Vis Trat Fin","Vis Trat Fin","Visu. Tratamen. Finalizad","Visu. Tratamen. Finalizad","Visu. Tratamen. Finalizad","@!                                           ","Pertence('01')                                                                                                                  ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'0'                                                                                                                             ","      ",01,"˛A"," "," "," ","N","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","0=Nao;1=Sim                                                                                                                     ","0=Nao;1=Sim                                                                                                                     ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N",""})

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

//HELP - "GBJ_VVALPE"
aHelp := { "Indica se os valores dos produtos / ",;
           "procedimentos ser„o exibidos no pron",;
           "tu·rio eletrÙnico"}
cHelp := "GBJ_VVALPE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GBJ_VISPLT"
aHelp := { "Indica se o profissional poder·",;
           "visualizar planos de tratamento",;
           "finalizados, permintindo a     ",;
           "repetiÁ„o de procedimentos.    "}
cHelp := "GBJ_VISPLT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)   



aRegs  := {}
AADD(aRegs,{"GTC","11","GTC_ITEMOR","C",02,00,"Item Orc    ","Item        ","Item        ","Item do Orcamento        ","Item del Presupuesto     ","Budget Item              ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛A"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               ","N","N","N"})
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

//HELP - "GTC_ITEMOR"
aHelp := { "N˙mero do item no orÁamento"}
cHelp := "GTC_ITEMOR"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)     


aRegs  := {}

AADD(aRegs,{"GA7","59","GA7_PRIORI","C",06,00,"Prioridade  ","Prioridade  ","Prioridade  ","Prioridade ExecuÁ„o      ","Prioridade ExecuÁ„o      ","Prioridade ExecuÁ„o      ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",00,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","1","N","N","               ","N","N","N"})
AADD(aRegs,{"GA7","60","GA7_DURMIN","C",05,00,"DuraÁ„o mÌnima","DuraÁ„o mÌnima","DuraÁ„o mÌnima","DuraÁ„o mÌnima procedimento","DuraÁ„o mÌnima procedimento","DuraÁ„o mÌnima procedimento","99:99","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",01,"˛A","","","","N","A","R","","","","","","","","","","1","N","","","N","N","N",""})
AADD(aRegs,{"GA7","61","GA7_URGENC","C",01,00,"Proc Urgencia ","Proc Urgencia ","Proc Urgencia ","Procedimento de Urgencia   ","Procedimento de Urgencia   ","Procedimento de Urgencia   ","@!                                           ","Pertence('01')                                                                                                                  ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'0'                                                                                                                             ","      ",01,"˛A"," "," "," ","S","A","R"," ","                                                                                                                                 ","0=N„o;1=Sim                                                                                                                     ","0=N„o;1=Sim                                                                                                                     ","0=N„o;1=Sim                                                                                                                     ","                    ","                                                            ","                                                                                ","   ","1","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N",""})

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


//HELP - "GA7_PRIORI"
aHelp := { "Prioridade de execuÁ„o do   ",;
           "procedimento"}
cHelp := "GA7_PRIORI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GA7_DURMIN"
aHelp := { "DuraÁ„o mÌnima do procedimento",;
           "(M˙ltipas marcaÁıes)"}
cHelp := "GA7_DURMIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GA7_URGENC"
aHelp := { " Indica se o procedimento pode",;
			" ser de urgencia"}
cHelp := "GA7_URGENC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 



aRegs  := {}
AADD(aRegs,{"GCY","C0","GCY_ORIMTV","C",01,00,"Orig. Motivo","Orig. Motivo","Orig. Motivo","Origem Motivo","Origem Motivo","Origem Motivo","@!","Pertence('012')","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",01,"˛A","0","","","N","A","R","","","0=Medico;1=Paciente;2=Empresa","0=Medico;1=Paciente;2=Empresa","0=Medico;1=Paciente;2=Empresa","","","","","","N","","","N","N","N",""})
AADD(aRegs,{"GCY","C1","GCY_ATEMTV","C",06,00,"Motivo atend","Motivo atend.","Motivo atend.","Motivo de atendimento","Motivo de atendimento","Motivo de atendimento","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",01,"˛A","","","","N","A","R","","","","","","","","","","","N","","","N","N","N",""})
AADD(aRegs,{"GCY","C2","GCY_USUMTV","C",25,00,"Usu·rio     ","Usu·rio     ","Usu·rio     ","Usu·rio realiz. agendamen","Usu·rio realiz. agendamen","Usu·rio realiz. agendamen","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",01,"˛A","","","","N","A","R","","","","","","","","","","","N","","","N","N","N",""})
AADD(aRegs,{"GCY","C3","GCY_CODSAL","C",06,00,"Cod. Sala   ","Cod. Sala   ","Room Code   ","Codigo Sala              ","Codigo Sala              ","Room Code                ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"êÄ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               "})
AADD(aRegs,{"GCY","C4","GCY_DINIAC","D",08,00,"Dt In At Con","Dt In At Con","Dt In At Con","Data Incio Atend Consulta ","Data Incio Atend Consulta ","Data Incio Atend Consulta ","@D                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ÑÄ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               "})
AADD(aRegs,{"GCY","C5","GCY_HINIAC","C",08,00,"Hr In At Con","Hr In At Con","Hr In At Con","Hora Incio Atend Consulta ","Hora Incio Atend Consulta ","Hora Incio Atend Consulta ","99:99:99                                     ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ÑÄ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               "})
AADD(aRegs,{"GCY","C6","GCY_USUCPA","C",25,00,"Usr Cham Pac","Usr Cham Pac","Usr Cham Pac","Usu·rio chamou paciente  ","Usu·rio chamou paciente  ","Usu·rio chamou paciente  ","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",01,"˛A","","","","N","A","R","","","","","","","","","","","N","","","N","N","N",""})
AADD(aRegs,{"GCY","C7","GCY_USURAT","C",25,00,"Usr Aten Pac","Usr Aten Pac","Usr Aten Pac","Usu·rio realiz. atendime.","Usu·rio realiz. atendime.","Usu·rio realiz. atendime.","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",01,"˛A","","","","N","A","R","","","","","","","","","","","N","","","N","N","N",""})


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

//HELP - "GCY_ORIMTV"
aHelp := { "Origem do motivo de atendimento"}
cHelp := "GCY_ORIMTV"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GCY_ATEMTV"
aHelp := { "Motivo do atendimento"}
cHelp := "GCY_ATEMTV"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  
    
//HELP - "GCY_USUMTV"
aHelp := { "Usu·rio que realizou o agendamento"}
cHelp := "GCY_USUMTV"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GCY_CODSAL"
aHelp := { "CÛdigo da sala em que o atendimento ",;
           "ser· realizado                      "}
cHelp := "GCY_CODSAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GCY_DINIAC"
aHelp := { "Data de inÌcio de atendimento ‡     ",;
           "consulta                            "}
cHelp := "GCY_DINIAC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GCY_HINIAC"
aHelp := { "Hora de inÌcio de atendimento ‡     ",;
           "consulta                            "}
cHelp := "GCY_HINIAC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GCY_USUCPA"
aHelp := { "Indica qual usu·rio realizou a      ",;
           "chamda do paciente no painel eletrÙ ",;
           "nico                                " }
cHelp := "GCY_USUCPA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GCY_USURAT"
aHelp := { "Indica qual usu·rio realizou o      ",;
           "atendimento ao paciente             "}
cHelp := "GCY_USURAT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)          



aRegs  := {}
AADD(aRegs,{"GBI","39","GBI_PRVCHD","N",03,00,"Prev. chegad","Prev. chegad","Prev. chegad","Previs. chegada do mater.","Previs. chegada do mater.","Previs. chegada do mater.","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",01,"˛A","0","","","N","A","R","","","","","","","","","","","N","","","N","N","N",""})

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

//HELP - "GBI_PRVCHD"
aHelp := { "Previs„o de chegada do material"}
cHelp := "GBI_PRVCHD"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)
  

aRegs  := {}
AADD(aRegs,{"GA2","09","GA2_GERSOL","C",01,00,"Gera solicit","Gera solicit","Gera solicit","Gera solicitacao?        ","Gera solicitacao?        ","Gera solicitacao?        ","@!                                           ","Pertence('012')                                                                                                                 ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛A","0"," "," ","N","A","R"," ","                                                                                                                                ","0=Nao;1=Agendamento;2=Atendimento                                                                                               ","0=Nao;1=Agendamento;2=Atendimento                                                                                               ","0=Nao;1=Agendamento;2=Atendimento                                                                                               ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               "})
AADD(aRegs,{"GA2","10","GA2_SESSAO","C",02,00,"Nro. Sessao ","Nro. Sessao ","Nro. Sessao ","Nro da sessao do proced. ","Nro da sessao do proced. ","Nro da sessao do proced. ","99                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛A"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","               "})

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

//HELP - "GA2_GERSOL"
aHelp := { " Gera solicitaÁ„o?"}
cHelp := "GA2_GERSOL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

//HELP - "GA2_SESSAO"
aHelp := { "Indica o n˙mero da sess„o do procedi",;
           "mento dentro procedimento padr„o    "}           
cHelp := "GA2_SESSAO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)       


//"GA2_ORIPAC" - INIBRW
dbSelectArea("SX3")
dbSetOrder(2)
dbGoTop()
If SX3->(MsSeek("GA2_ORIPAC"))
	if empty(SX3->X3_INIBRW)
		RecLock("SX3",.F.)
		SX3->X3_INIBRW := "'0'"
		SX3->( MsUnlock() )
		cTexto += "GA2\"
	endif
EndIf 

aRegs  := {}
AADD(aRegs,{"GAI","35","GAI_CODAGE","C",06,00,"CÛd. Agenda","CÛd. Agenda","CÛd. Agenda","CÛdigo da agenda","CÛdigo da agenda","CÛdigo da agenda","999999","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",01,"˛A","","","","N","A","R","","","","","","","","","","","N","","","N","N","N",""})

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

//HELP - "GAI_CODAGE"                            
aHelp := { "CÛdigo do agendamento que gerou a   ",;
           "solicitaÁ„o                         "}
cHelp := "GAI_CODAGE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


  
aRegs  := {}
AADD(aRegs,{"GMA","38","GMA_ORIPAC","C",06,00,"Origem      ","Origen      ","Origin      ","Origem do paciente       ","Origen del paciente      ","Patient Origin           ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GD0   ",01,"˛A"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","1","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N",""})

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

//HELP - "GMA_ORIPAC"
aHelp := { " Informe a origem do paciente"} 
cHelp := "GMA_ORIPAC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 



aRegs  := {}
AADD(aRegs,{"GM9","35","GM9_ORIPAC","C",06,00,"Origem      ","Origen      ","Origin      ","Origem do paciente       ","Origen del paciente      ","Patient Origin           ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GD0   ",01,"˛A"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","1","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N",""})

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

//HELP - "GM9_ORIPAC"
aHelp := { " Informe a origem do paciente."}
cHelp := "GM9_ORIPAC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 


aRegs  := {}
AADD(aRegs,{"GFD","31","GFD_RESFIN","C",06,00,"CÛd. Cliente","CÛd. Cliente","CÛd. Cliente","CÛd. cliente(Resp.Fin)   ","CÛd. cliente(Resp.Fin)   ","CÛd. cliente(Resp.Fin)   ","@!                                           ","HS_SeekRet('SA1','M->GFD_RESFIN',1, .F.,  {'GFD_DRESFI','GFD_NOME'} ,  {'A1_NOME','A1_NOME'} )                                  ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","SA1   ",01,"˛A"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","1","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N",""})
AADD(aRegs,{"GFD","32","GFD_DRESFI","C",40,00,"Nome        ","Nombre      ","Name        ","Nome do cliente(Resp.Fin)","Nome do cliente(Resp.Fin)","Nome do cliente(Resp.Fin)","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(Inclui,HS_IniPadr('SA1', 1, GFD->GFD_RESFIN, 'A1_NOME',,.F.),'')                                                             ","      ",01,"˛A"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","1","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N",""})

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

//HELP - "GFD_RESFIN"
aHelp := { "Informe o respons·vel ",;
           " financeiro pelo paciente"}			
cHelp := "GFD_RESFIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GFD_DRESFI"
aHelp := { "Nome do respons·vel ",;
           " financeiro pelo paciente"}			
cHelp := "GFD_DRESFI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  
                   




RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))   

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSIX  ≥ Autor ≥ Saude                 ≥ Data ≥04/05/2011≥±±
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
AADD(aRegs,{"GBH","7","GBH_FILIAL+GBH_CODCLI                                                                                                                                           ","Cod Cliente                                                           ","Cod Cliente                                                           ","Cod Cliente                                                           ","U","                                                                                                                                                                ","          ","N"})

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



aRegs  := {}
AADD(aRegs,{"GTH","2","GTH_FILIAL+GTH_ORCGER+GTH_ITEMOR                                                                                                                                ","Cod.Orcam.+Cod.item                                                  ","Cod.Orcam.+Cod.item                                                  ","Cod.Orcam.+Cod.item                                                  ","U","                                                                                                                                                                ","          ","N"})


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

aRegs  := {}
AADD(aRegs,{"GTD","2","GTD_FILIAL+GTD_ORCGER+GTD_ITEMOR                                                                                                                                ","Cod.Orcam.+Cod.item                                                  ","Cod.Orcam.+Cod.item                                                  ","Cod.Orcam.+Cod.item                                                  ","U","                                                                                                                                                                ","          ","N"})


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

aRegs  := {}
AADD(aRegs,{"GTO","1","GTO_FILIAL+GTO_NUMFAT+GTO_CODPRO+GTO_ITEM                                                                                                                       ","Codigo do orcamento + Procedimento + Item                            ","Codigo do orcamento + Procedimento                                   ","Codigo do orcamento + Procedimento                                   ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GTO","2","GTO_FILIAL+GTO_NUMFAT+GTO_ITEMOR+GTO_ITEM                                                                                                                       ","Codigo do orcamento + Item OrÁamento                                 ","Codigo do orcamento + Item OrÁamento                                 ","Codigo do orcamento + Item OrÁamento                                 ","S","                                                                                                                                                                ","          ","S"})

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

aRegs  := {}       
AADD(aRegs,{"GTC","2","GTC_FILIAL+GTC_NUMFAT+GTC_ITEMOR+GTC_ITEM                                                                                                                       ","Codigo do orcamento + Item OrÁamento                                 ","Codigo do orcamento + Item OrÁamento                                 ","Codigo do orcamento + Item OrÁamento                                 ","S","                                                                                                                                                                ","          ","S"})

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



aRegs  := {}
AADD(aRegs,{"GTJ","1","GTJ_FILIAL+GTJ_NUMORC+GTJ_ITEM                                                                                                                                  ","Codigo do orcamento                                                   ","Codigo do orcamento                                                   ","Codigo do orcamento                                                   ","S","                                                                                                                                                                ","          ","S"})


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
±±≥Funáao    ≥ GeraSX6  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSX6()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.


aRegs  := {}
AADD(aRegs,{Space(FWSizeFilial()),"MV_TPPRSB1","C","HSP- Tipo padr„o do procedimento para o vinculo   ","                                                  ","                                                  "," na tabela SB1                                      ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ","PA                                                                                                                                                                                                                                                        ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","U"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{Space(FWSizeFilial()),"MV_CODAVAL","C","HSP- CÛdigo do procedimento padr„o para avaliaÁ„o ","                                                  ","                                                  ","                                                    ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","U"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{Space(FWSizeFilial()),"MV_MAXAGE" ,"N","HSP- Numero maximo de faturas em aberto para ","","","agendamento","","","","","","1","1","1","S","N","","","","",""})
AADD(aRegs,{Space(FWSizeFilial()),"MV_MAXATE" ,"N","HSP- Numero maximo de faturas em aberto para ","","","atendimento","","","","","","1","1","1","S","N","","","","",""})
AADD(aRegs,{Space(FWSizeFilial()),"MV_MAXDIA" ,"N","HSP- Numero de dias para atendimento apÛs o  ","","","vencimento da fatura","","","","","","1","1","1","S","N","","","","",""})
AADD(aRegs,{Space(FWSizeFilial()),"MV_NUMANT" ,"N","HSP- Dias de antecedencia para desmarcaÁ„o   ","","","automatica das consultas com dÈbito financeiro","","","","","","1","1","1","S","N","","","","",""})
AADD(aRegs,{Space(FWSizeFilial()),"MV_MCAUTO" ,"C","HSP- Codigo do motivo de cancelamento para   ","","","desmarcaÁ„o automatica","","","","","","000001","000001","000001","S","N","","","","",""})
AADD(aRegs,{Space(FWSizeFilial()),"MV_MUDMPI" ,"L","HSP- Informa se mudar· o mapeamento de imagem","","","ao chamar o paciente no prontuario","","","","","",".F.",".F.",".F.","S","N","","","","",""})
AADD(aRegs,{Space(FWSizeFilial()),"MV_PSSCPE" ,"L","HSP- Abre a tela de senha no prontuario para ","",""," aÁıes no paciente"                   ,"","",""                 ,"","",".F.",".F.",".F.","S","N","","","","",""})
AADD(aRegs,{Space(FWSizeFilial()),"MV_PSSTIP" ,"C","HSP- Informa o tipo de senha solicitada para aÁıes","",""," no paciente ('M' MÈdico / 'S' Usu·rio Superior). ","","","                                                  ","","","M"  ,"M"  ,"M"  ,"S","N","","","","",""})
AADD(aRegs,{Space(FWSizeFilial()),"MV_REOPLT" ,"L","HSP- Indica se permitir· alterar a prioridade dos ","","","procedimentos no plano de tratamento do paciente  ","","","quando houver incomptabilidade com o prÈ requisito","","",".F.",".F.",".F.","S","N","","","","",""})
AADD(aRegs,{Space(FWSizeFilial()),"MV_PNLCLI" ,"L","HSP- Indica se utiliza painel de chamadas no      ","","","processo de clinicas                              ","","","                                                  ","","",".F.",".F.",".F.","S","N","","","","",""})
AADD(aRegs,{Space(FWSizeFilial()),"MV_QTDREP" ,"N","HSP- Indica a quantidade m·xima de repetiÁıes de  ","","","procedimentos para cada plano de tratamento /     ","","","orÁamento                                         ","","","1","1","1","S","N","","","","",""})
AADD(aRegs,{Space(FWSizeFilial()),"MV_AGDPRI" ,"L","HSP- Indica se permitir· agendamento de procedimen","","","tos do plano de tratamento quando houver outro(S) ","","","procedimento(S) de maior prioridade n„o agendados.","","",".F.",".F.",".F.","S","N","","","","",""})

dbSelectArea("SX6")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SX6", lInclui)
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



RestArea(aArea)
Return('SX6 : ' + cTexto  + CHR(13) + CHR(10)) 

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

AADD(aRegs,{"HSPSB1","1","01","DB","Produtos            ","Produtos            ","Produtos            ","SB1                                                                                                                                                                                                                                                       ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSPSB1","2","01","01","Codigo              ","Codigo              ","Codigo              ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSPSB1","2","02","03","Descricao + Codigo  ","Descripcion + Codigo","Description + Codigo","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSPSB1","4","01","01","Codigo              ","Codigo              ","Codigo              ","B1_COD                                                                                                                                                                                                                                                    ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSPSB1","4","01","02","Descricao           ","Descripcion         ","Description         ","B1_DESC                                                                                                                                                                                                                                                   ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSPSB1","4","02","01","Codigo              ","Codigo              ","Codigo              ","B1_COD                                                                                                                                                                                                                                                    ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSPSB1","4","02","02","Descricao           ","Descripcion         ","Description         ","B1_DESC                                                                                                                                                                                                                                                   ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSPSB1","5","01","  ","                    ","                    ","                    ","SB1->B1_COD                                                                                                                                                                                                                                               ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSPSB1","6","01","  ","                    ","                    ","                    ","#HS_FilHB1                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})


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

// Cria grupo de perguntas "HSPM61"
cPerg 									:= PADR("HSPM61", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Cliente ?                     ","øCliente ?                    ","Customer ?                    ","MV_CH1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","S","   ","              ","                                        ","      "})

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
		AADD(aHelpPor,"Informe o cliente para a consulta.")
	ENDIF
	PutSX1Help("P."+alltrim(cPerg)+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)
	
	cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
	
Next

// Adiciona item ao grupo de perguntas HSPM57
cPerg 									:= PADR("HSPM57", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"02","Filtrar por ?                 ","Filtrar por ?                 ","Filtrar por ?                 ","MV_CH0","C",01,00,00,"C","                     ","MV_PAR02       ","Especialidade       ","               ","               ","                                                            ","               ","Prof. Logado          ","               ","               ","                                                            ","               ","Todos pacientes","               ","               ","                                                            ","               ","        ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Sala                          ","Sala                          ","Sala                          ","MV_CH0","C",06,00,00,"C","hs_vldSala()         ","MV_PAR03       ","                    ","               ","               ","                                                            ","               ","                      ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","        ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GF3   ","N","   ","          ","                                        "})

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
		AADD(aHelpPor,"Informe o filtro para exibiÁ„o do(s)    ")
		AADD(aHelpPor,"pacientes (Especialidade / Profissional ")
		AADD(aHelpPor,"logado).                                ")
		//PutSX1Help("S."+alltrim(cPerg)+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)
	ELSEIF i == 2
		AADD(aHelpPor,"Informe a sala em que o atendimento ser·")
		AADD(aHelpPor,"realizado (InformaÁ„o ser· exibida no   ")
		AADD(aHelpPor,"painel de atendimento).                 ")
		//PutSX1Help("S."+alltrim(cPerg)+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)
	ENDIF
	PutSX1Help("P."+alltrim(cPerg)+aRegs[i,2]+".",aHelpPor,aHelpEng,aHelpSpa)	
	
	cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
	
Next

// Adiciona item ao grupo de perguntas HSPM59
cPerg 									:= PADR("HSPM59", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"06","Tamanho Fonte Paciente          ","Tamanho Fonte Paciente       ","Tamanho Fonte Paciente   ","MV_CH6","N",02,00,00,"G","                                                            ","MV_PAR06       ","       ","               ","               ","20","               "," ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","        ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Exibir box paciente ?","Exibir box paciente ?","Exibir box paciente ?","MV_CH7","C",01,00,00,"C","                                                            ","MV_PAR07       ","Sim","               ","               ","","               ","N„o","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","        ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Exibir nomes coloridos?","Exibir nomes coloridos?","Exibir nomes coloridos?","MV_CH8","C",01,00,00,"C","                                                            ","MV_PAR08       ","Sim","               ","               ","","               ","N„o","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","        ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Tipo de Painel?","Tipo de Painel?","Tipo de Painel?","MV_CH9","C",01,00,00,"C","                                                            ","MV_PAR09       ","Atendimento","               ","               ","","               ","Comercial","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","        ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
	lInclui := !dbSeek(cPerg + aRegs[i,2])
	RecLock("SX1", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			FieldPut(j,aRegs[i,j])
		Endif
	Next j
	MsUnlock()
	
	aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
	
	IF i == 1
		AADD(aHelpPor,"Informe o tamanho da fonte para exibiÁ„o ")
		AADD(aHelpPor,"do nome do paciente / nome do mÈdico / sala")
		PutSX1Help("P."+alltrim(cPerg)+aRegs[i,2]+".",aHelpPor,aHelpEng,aHelpSpa)
	ENDIF
	
	IF i == 2
		AADD(aHelpPor,"Indica se ser· exibido o box na visualizaÁ„o ")
		AADD(aHelpPor,"do(s) paciente(s) chamados" )
	ENDIF
	IF i == 3
		AADD(aHelpPor,"Indica se os nomes dos pacientes ser„o exibidos")
		AADD(aHelpPor,"com a fonte colorida" )
	ENDIF 
	IF i == 4
		AADD(aHelpPor,"Indica se o painel exibido ser· para visualizaÁ„o ")
		AADD(aHelpPor,"do comercial ou dos pacientes chamados(atendimentos)." )
	ENDIF	
	PutSX1Help("P."+alltrim(cPerg)+aRegs[i,2]+".",aHelpPor,aHelpEng,aHelpSpa)
	
	cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
	
Next i

RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))
