#INCLUDE "protheus.ch" 
#INCLUDE "UPDGHPAD.ch"
                      
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ UPDGH039()≥ Autor ≥ Saude                 ≥ Data ≥ 30.08.11 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Atualizacao das tabelas do GH    			               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Gestao Hospitalar                                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Nenhum                                                      ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±                 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

User Function UPDGH039()
    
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
Private cCompat   := "UPDGH039"
Private cFnc      := "Repasse Particular - Mogidonto"
Private cRef      := ""
Private cRef2     := ""
Set Dele On      
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Monta texto para janela de processamento                                   ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
aadd(aSays,STR0002)  //"Esta rotina ir· efetuar a compatibilizaÁ„o dos dicion·rios e banco de dados,"
aadd(aSays,STR0003)//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   Requisito: " + cFnc)
aadd(aSays,STR0004 + cRef)  //"   ReferÍncia: "
aadd(aSays, "                       "  + cRef2)  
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
			cTexto += STR0025 + aRecnoSM0[nI][2] + chr(10) + chr(13)//"Grupo Empresa: "

			ProcRegua(8)
            

			If  SM0->M0_CODIGO <> cCodigo   //SÛ ir· executar manutenÁ„o no SX se For Grupo Empresas Diferentes
			
				Begin Transaction
			
       			            
				//###########################################
				//###   Atualiza o dicionario de dados    ###
				//###########################################

				IncProc("Analisando Dicionarios...")
       			cTexto += GeraSX3()
       			
       			//###########################################
				//### Atualiza o dicionario de perguntas. ###
				//###########################################
				IncProc("Analisando Parametros...")
				cTexto += GeraSX6()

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
aAdd( aRegs, { ;
	'GTL'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'GTL_CODDEN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	tamSx3("B04_CODIGO")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Dent/Reg'														, ; //X3_TITULO
	'Cod Dent/Reg'														, ; //X3_TITSPA
	'Cod Dent/Reg'														, ; //X3_TITENG
	'Codigo do dente / regiao '											, ; //X3_DESCRIC
	'Codigo do dente / regiao '											, ; //X3_DESCSPA
	'Codigo do dente / regiao '											, ; //X3_DESCENG
	x3Picture("B04_CODIGO")												, ; //X3_PICTURE
	'HS_SeekRet("B04","M->GTL_CODDEN",1, .F., "GTL_DESDEN", "B04_DESCRI")                                                            ', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'B04HSP'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	' ',																	 ; //X3_OBRIGAT
	'                                                                                                                                ', ; //X3_VLDUSER
	'                                                                                                                                ', ; //X3_CBOX
	'                                                                                                                                ', ; //X3_CBOXSPA
	'                                                                                                                                ', ; //X3_CBOXENG
	'                    '												, ; //X3_PICTVAR
	'SuperGetMv("MV_CRITDRF",,.F. )                              '	, ; //X3_WHEN
	'                                                                                ', ; //X3_INIBRW
	'   '																	, ; //X3_GRPSXG
	' '																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	'                                                                                                                                                                                                                                                          ',;  //X3_CONDSQL
	'                                                                                                                                                                                                                                                          ',;  //X3_CHKSQL
	'N',;  //X3_IDXSRV
	'N',;  //X3_ORTOGRA
	'N',;  //X3_IDXFLD
	'               ',;  //X3_TELA
	'   ',;				//X3_AGRUP
	'2',; 					 //X3_POS
	} )

aAdd( aRegs, { ;
	'GTL'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'GTL_DESDEN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	tamSx3("B04_DESCRI")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Des Dent/Reg'														, ; //X3_TITULO
	'Des Dent/Reg'														, ; //X3_TITSPA
	'Des Dent/Reg'														, ; //X3_TITENG
	'Descricao do dente/regiao'											, ; //X3_DESCRIC
	'Descricao do dente/regiao'											, ; //X3_DESCSPA
	'Descricao do dente/regiao'											, ; //X3_DESCENG
	x3Picture("B04_CODIGO")												, ; //X3_PICTURE
	'                                                                                                                                ', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(!Inclui,HS_INIPADR("B04",1,M->GTL_CODDEN,"B04_DESCRI"),"")                                                                   ', ; //X3_RELACAO
	'   '																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	' ',																	 ; //X3_OBRIGAT
	'                                                                                                                                ', ; //X3_VLDUSER
	'                                                                                                                                ', ; //X3_CBOX
	'                                                                                                                                ', ; //X3_CBOXSPA
	'                                                                                                                                ', ; //X3_CBOXENG
	'                    '												, ; //X3_PICTVAR
	'                                                            '	, ; //X3_WHEN
	'HS_INIPADR("B04",1,GTL->GTL_CODDEN,"B04_DESCRI")                                ', ; //X3_INIBRW
	'   '																	, ; //X3_GRPSXG
	' '																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	'                                                                                                                                                                                                                                                          ',;  //X3_CONDSQL
	'                                                                                                                                                                                                                                                          ',;  //X3_CHKSQL
	'N',;  //X3_IDXSRV
	'N',;  //X3_ORTOGRA
	'N',;  //X3_IDXFLD
	'               ',;  //X3_TELA
	'   ',;				//X3_AGRUP
	'2',; 					 //X3_POS
	} )

aAdd( aRegs, { ;
	'GTL'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'GTL_CODFAC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	tamSx3("B09_FADENT")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Face Dente  '														, ; //X3_TITULO
	'Face Dente  '														, ; //X3_TITSPA
	'Face Dente  '														, ; //X3_TITENG
	'Codigo da face do dente  '											, ; //X3_DESCRIC
	'Codigo da face do dente  '											, ; //X3_DESCSPA
	'Codigo da face do dente  '											, ; //X3_DESCENG
	x3Picture("B09_FADENT")												, ; //X3_PICTURE
	'HS_SeekRet("B09","M->GTL_CODFAC",1, .F., "GTL_DESFAC", "B09_FACDES")                                                            ', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'B09HSP'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	' ',																	 ; //X3_OBRIGAT
	'                                                                                                                                ', ; //X3_VLDUSER
	'                                                                                                                                ', ; //X3_CBOX
	'                                                                                                                                ', ; //X3_CBOXSPA
	'                                                                                                                                ', ; //X3_CBOXENG
	'                    '												, ; //X3_PICTVAR
	'SuperGetMv("MV_CRITDRF",,.F. )                              '	, ; //X3_WHEN
	'                                                                                ', ; //X3_INIBRW
	'   '																	, ; //X3_GRPSXG
	' '																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	'                                                                                                                                                                                                                                                          ',;  //X3_CONDSQL
	'                                                                                                                                                                                                                                                          ',;  //X3_CHKSQL
	'N',;  //X3_IDXSRV
	'N',;  //X3_ORTOGRA
	'N',;  //X3_IDXFLD
	'               ',;  //X3_TELA
	'   ',;				//X3_AGRUP
	'2',; 					 //X3_POS
	} )

aAdd( aRegs, { ;
	'GTL'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'GTL_DESFAC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1                       												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Des Face Den'														, ; //X3_TITULO
	'Des Face Den'														, ; //X3_TITSPA
	'Des Face Den'														, ; //X3_TITENG
	'Descr. da face do dente  '											, ; //X3_DESCRIC
	'Descr. da face do dente  '											, ; //X3_DESCSPA
	'Descr. da face do dente  '											, ; //X3_DESCENG
	x3Picture("B09_FACDES")												, ; //X3_PICTURE
	'                                                                                                                                ', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(!INCLUI,HS_INIPADR("B09",1,GTL->GTL_CODFAC,"B09_FACDES"), "")                                                                ', ; //X3_RELACAO
	'   '																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	' ',																	 ; //X3_OBRIGAT
	'                                                                                                                                ', ; //X3_VLDUSER
	'                                                                                                                                ', ; //X3_CBOX
	'                                                                                                                                ', ; //X3_CBOXSPA
	'                                                                                                                                ', ; //X3_CBOXENG
	'                    '												, ; //X3_PICTVAR
	'                                                            '	, ; //X3_WHEN
	'HS_INIPADR("B09",1,M->GTL_CODFAC,"B09_FACDES")                                  ', ; //X3_INIBRW
	'   '																	, ; //X3_GRPSXG
	' '																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	'                                                                                                                                                                                                                                                          ',;  //X3_CONDSQL
	'                                                                                                                                                                                                                                                          ',;  //X3_CHKSQL
	'N',;  //X3_IDXSRV
	'N',;  //X3_ORTOGRA
	'N',;  //X3_IDXFLD
	'               ',;  //X3_TELA
	'   ',;				//X3_AGRUP
	'2',; 					 //X3_POS
	} )


aAdd( aRegs, { ;
	'GD7'																	, ; //X3_ARQUIVO
	'A3'																	, ; //X3_ORDEM
	'GD7_ITEFAT'															, ; //X3_CAMPO
	'L'																		, ; //X3_TIPO
	1                    	      											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item Faturad'														, ; //X3_TITULO
	'Item Faturad'														, ; //X3_TITSPA
	'Item Faturad'														, ; //X3_TITENG
	'Item Faturado?'          											, ; //X3_DESCRIC
	'Item Faturado?'		            									, ; //X3_DESCSPA
	'Item Faturado?'      			    								, ; //X3_DESCENG
	''                  					    							, ; //X3_PICTURE
	'                                                                                                                                ', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'      '																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	' ',																	 ; //X3_OBRIGAT
	'                                                                                                                                ', ; //X3_VLDUSER
	'                                                                                                                                ', ; //X3_CBOX
	'                                                                                                                                ', ; //X3_CBOXSPA
	'                                                                                                                                ', ; //X3_CBOXENG
	'                    '												, ; //X3_PICTVAR
	'                                                            '	, ; //X3_WHEN
	'                                                                                ', ; //X3_INIBRW
	'   '																	, ; //X3_GRPSXG
	' '																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	'                                                                                                                                                                                                                                                          ',;  //X3_CONDSQL
	'                                                                                                                                                                                                                                                          ',;  //X3_CHKSQL
	'N',;  //X3_IDXSRV
	'N',;  //X3_ORTOGRA
	'N',;  //X3_IDXFLD
	'               ',;  //X3_TELA
	'   ',;				//X3_AGRUP
	'2',; 					 //X3_POS
	} )


aAdd( aRegs, { ;
	'GTJ'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'GTJ_CRMEXE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	tamSx3("GBJ_CRM")[1]	      											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'CRM Executan'														, ; //X3_TITULO
	'CRM Executan'														, ; //X3_TITSPA
	'CRM Executan'														, ; //X3_TITENG
	'CRM do executante do proc'											, ; //X3_DESCRIC
	'CRM do executante do proc'											, ; //X3_DESCSPA
	'CRM do executante do proc'											, ; //X3_DESCENG
	x3Picture("GBJ_CRM")												, ; //X3_PICTURE
	'                                                                                                                                ', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'      '																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	' ',																	 ; //X3_OBRIGAT
	'                                                                                                                                ', ; //X3_VLDUSER
	'                                                                                                                                ', ; //X3_CBOX
	'                                                                                                                                ', ; //X3_CBOXSPA
	'                                                                                                                                ', ; //X3_CBOXENG
	'                    '												, ; //X3_PICTVAR
	'                                                            '	, ; //X3_WHEN
	'                                                                                ', ; //X3_INIBRW
	'   '																	, ; //X3_GRPSXG
	' '																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	'                                                                                                                                                                                                                                                          ',;  //X3_CONDSQL
	'                                                                                                                                                                                                                                                          ',;  //X3_CHKSQL
	'N',;  //X3_IDXSRV
	'N',;  //X3_ORTOGRA
	'N',;  //X3_IDXFLD
	'               ',;  //X3_TELA
	'   ',;				//X3_AGRUP
	'2',; 					 //X3_POS
	} )

aAdd( aRegs, { ;
	'GTJ'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'GTJ_ITEREP'															, ; //X3_CAMPO
	'L'																		, ; //X3_TIPO
	1                   	      											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item Repetid'														, ; //X3_TITULO
	'Item Repetid'														, ; //X3_TITSPA
	'Item Repetid'														, ; //X3_TITENG
	'Item Repetido?'          											, ; //X3_DESCRIC
	'Item Repetido?'		            									, ; //X3_DESCSPA
	'Item Repetido?'      			    								, ; //X3_DESCENG
	''                  					    							, ; //X3_PICTURE
	'                                                                                                                                ', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'      '																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	' ',																	 ; //X3_OBRIGAT
	'                                                                                                                                ', ; //X3_VLDUSER
	'                                                                                                                                ', ; //X3_CBOX
	'                                                                                                                                ', ; //X3_CBOXSPA
	'                                                                                                                                ', ; //X3_CBOXENG
	'                    '												, ; //X3_PICTVAR
	'                                                            '	, ; //X3_WHEN
	'                                                                                ', ; //X3_INIBRW
	'   '																	, ; //X3_GRPSXG
	' '																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	'                                                                                                                                                                                                                                                          ',;  //X3_CONDSQL
	'                                                                                                                                                                                                                                                          ',;  //X3_CHKSQL
	'N',;  //X3_IDXSRV
	'N',;  //X3_ORTOGRA
	'N',;  //X3_IDXFLD
	'               ',;  //X3_TELA
	'   ',;				//X3_AGRUP
	'2',; 					 //X3_POS
	} )

aAdd( aRegs, { ;
	'GTJ'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'GTJ_CRMANT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	tamSx3("GBJ_CRM")[1]	      											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'CRM Exec Ant'														, ; //X3_TITULO
	'CRM Exec Ant'														, ; //X3_TITSPA
	'CRM Exec Ant'														, ; //X3_TITENG
	'CRM executante anterior  '											, ; //X3_DESCRIC
	'CRM executante anterior  '											, ; //X3_DESCSPA
	'CRM executante anterior  '											, ; //X3_DESCENG
	x3Picture("GBJ_CRM")												, ; //X3_PICTURE
	'                                                                                                                                ', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'      '																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	' ',																	 ; //X3_OBRIGAT
	'                                                                                                                                ', ; //X3_VLDUSER
	'                                                                                                                                ', ; //X3_CBOX
	'                                                                                                                                ', ; //X3_CBOXSPA
	'                                                                                                                                ', ; //X3_CBOXENG
	'                    '												, ; //X3_PICTVAR
	'                                                            '	, ; //X3_WHEN
	'                                                                                ', ; //X3_INIBRW
	'   '																	, ; //X3_GRPSXG
	' '																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	'                                                                                                                                                                                                                                                          ',;  //X3_CONDSQL
	'                                                                                                                                                                                                                                                          ',;  //X3_CHKSQL
	'N',;  //X3_IDXSRV
	'N',;  //X3_ORTOGRA
	'N',;  //X3_IDXFLD
	'               ',;  //X3_TELA
	'   ',;				//X3_AGRUP
	'2',; 					 //X3_POS
	} )

aAdd( aRegs, { ;
	'GT9'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'GT9_TABUTI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	06					      											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tabela Cob. '														, ; //X3_TITULO
	'Tabela Cob. '														, ; //X3_TITSPA
	'Tabela Cob. '														, ; //X3_TITENG
	'Tabela CobranÁa utilizada'											, ; //X3_DESCRIC
	'Tabela CobranÁa utilizada'											, ; //X3_DESCSPA
	'Tabela CobranÁa utilizada'											, ; //X3_DESCENG
	'@!'                  												, ; //X3_PICTURE
	'                                                                                                                                ', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'      '																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	' '			,; //X3_OBRIGAT
	'                                                                                                                                ', ; //X3_VLDUSER
	'                                                                                                                                ', ; //X3_CBOX
	'                                                                                                                                ', ; //X3_CBOXSPA
	'                                                                                                                                ', ; //X3_CBOXENG
	'                    '												, ; //X3_PICTVAR
	'                                                            '	, ; //X3_WHEN
	'                                                                                ', ; //X3_INIBRW
	'   '																	, ; //X3_GRPSXG
	' '																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	'                                                                                                                                                                                                                                                          ',;  //X3_CONDSQL
	'                                                                                                                                                                                                                                                          ',;  //X3_CHKSQL
	'N',;  //X3_IDXSRV
	'N',;  //X3_ORTOGRA
	'N',;  //X3_IDXFLD
	'               ',;  //X3_TELA
	'   ',;				//X3_AGRUP
	'2',; 					 //X3_POS
	} )


DbSelectArea("SX3")
DbSetOrder(1)

For i := 1 To Len(aRegs)
	
	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf
	
	DbSetOrder(2)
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

//HELP - GTL_CODDEN
aHelp := {,;
	"Define o sistema dentario (dente/ ",;
	"regiao) vinculado ‡ critica do pro",;
	"cedimento.                        ",;
}
cHelp := "GTL_CODDEN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)   

//HELP - GTL_DESDEN
aHelp := {,;
	"DescriÁ„o do sistema dentario     ",;
	"(dente/regiao) vinculado ‡ critica",;
	" do procedimento.                 ",;
}
cHelp := "GTL_DESDEN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)    


//HELP - GTL_CODFAC
aHelp := {,;
	"Define a face do dente vinculada ‡",;
	"crÌtica                           ",;
}
cHelp := "GTL_CODFAC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)     

//HELP - GTL_DESFAC
aHelp := {,;
	"DescriÁ„o da face do dente vincula",;
	"da ‡ crÌtica do procedimento.      ",;
}
cHelp := "GTL_DESFAC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//HELP - GD7_ITEFAT
aHelp := {,;
	"Indica se o item ja foi faturado  ",;
	"(Valido somente para repasse partic",;
	"ular).                             ",;
}
cHelp := "GD7_ITEFAT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)
     

//HELP - GTJ_CRMEXE
aHelp := {,;
	"Numero no conselho (CRM, CRO, etc)",;
	"do profissional que realizou o proc",;
	"edimento.                          ",;
}
cHelp := "GTJ_CRMEXE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//HELP - GTJ_ITEREP
aHelp := {,;
	"Indica se o item È repetido       ",;
}

cHelp := "GTJ_ITEREP"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - GTJ_CRMANT
aHelp := {,;
	"Numero no conselho (CRM, CRO, etc)",;
	"do profissional que realizou o proc",;
	"edimento anteriormente (Procediment",;
	"o repetido)                        ",;
}
cHelp := "GTJ_CRMEXE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//Ajustando o CBOX GCZ_STATUS
DbSelectArea("SX3")
DbSetOrder(2)
if DbSeek("GCZ_STATUS")
	RecLock("SX3", .F.)
	SX3->X3_CBOX := "0=Ctrl Contas;1=Faturamento;2=Faturado;3=Lot Atrib;4=Gerad Fatura;5=Ass Ext.Conv;6=Liquidado;7=Quitado;8=Reap.SUS;9=Repasse Part"
	MsUnLock()
endif



RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))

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
Local aArea 		:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.


aRegs  := {}
AADD(aRegs,{;
	Space(FWSizeFilial()),; //X6_FIL
	"MV_CRITDRF",; //X6_VAR
	"L",; //X6_TIPO
	"HSP- Indica se ha cadastro/validaÁ„o de criticas  ",; //X6_DESCRIC
	"                                                  ",; //X6_DSCSPA
	"                                                  ",; //X6_DSCENG
	" de agendamento para procedimentos por dente /    ",; //X6_DESC1
	"                                                  ",; //X6_DSCSPA1
	"                                                  ",; //X6_DSCENG1
	"regi„o / face.                                    ",; //X6_DESC2
	"                                                  ",; //X6_DSCSPA2
	"                                                  ",; //X6_DSCENG2
	".F.                                                                                                                                                                                                                                                       ",; //X6_CONTEUD
	".F.                                                                                                                                                                                                                                                       ",; //X6_CONTSPA
	".F.                                                                                                                                                                                                                                                       ",; //X6_CONTENG
	"S",; //X6_PROPRI
	"N",; //X6_PYME
	"                                                                                                                                ",; //X6_VALID
	"                                                                                                                                ",; //X6_INIT
	"                                                                                                                                                                                                                                                          ",; //X6_DEFPOR
	"                                                                                                                                                                                                                                                          ",; //X6_DEFSPA
	"                                                                                                                                                                                                                                                          ",; //X6_DEFENG
	})

AADD(aRegs,{;
	Space(FWSizeFilial()),; //X6_FIL
	"MV_GERREPA",; //X6_VAR
	"L",; //X6_TIPO
	"HSP- Indica se devera gerar o valor de repasse par",; //X6_DESCRIC
	"                                                  ",; //X6_DSCSPA
	"                                                  ",; //X6_DSCENG
	"a o profissional automaticamente ao finalizar proc",; //X6_DESC1
	"                                                  ",; //X6_DSCSPA1
	"                                                  ",; //X6_DSCENG1
	"edimentos no Prontuario Eletronico(HSPAHM57)      ",; //X6_DESC2
	"                                                  ",; //X6_DSCSPA2
	"                                                  ",; //X6_DSCENG2
	".F.                                                                                                                                                                                                                                                       ",; //X6_CONTEUD
	".F.                                                                                                                                                                                                                                                       ",; //X6_CONTSPA
	".F.                                                                                                                                                                                                                                                       ",; //X6_CONTENG
	"S",; //X6_PROPRI
	"N",; //X6_PYME
	"                                                                                                                                ",; //X6_VALID
	"                                                                                                                                ",; //X6_INIT
	"                                                                                                                                                                                                                                                          ",; //X6_DEFPOR
	"                                                                                                                                                                                                                                                          ",; //X6_DEFSPA
	"                                                                                                                                                                                                                                                          ",; //X6_DEFENG
	})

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


RestArea(aArea)
Return('SX6 : ' + cTexto  + CHR(13) + CHR(10))
