#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH' 
#INCLUDE 'RWMAKE.CH'
#include "apwizard.ch"
#INCLUDE "SDIC.CH"
#Include 'TopConn.ch'
#Include "DBTREE.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} ATUVER
/*/
//-------------------------------------------------------------------
Function ATUVER()
Local   aSay     := {}
Local   aButton  := {}
Local   nOpc     := 0
Local   lOk      := .T.
Local nX
Local oWizard
Local oGet4, oGet2, oGet3
Local cGet2 
Local cGet3 
lOCAL cGet4:=SPACE(6)
Local nPanel
Local aWiz := {{.F., ""}}
Local oLbxWiz
Local oChkTWiz
Local oChkIWiz 
Local lChkTWiz := .F. 
Local lChkIWiz := .F.
Local lWiz := .F.  
Private nRet    := 2

aFuncs:={}
 // IMPORTANTE : NAO ALTERAR A ORDEM DE PROCESSAMENTO DOS FONTES.
 aAdd( aFuncs, { 'Ato Processual '           	,'JURA051','NRO'} )
 aAdd( aFuncs, { 'Escritorio'                   ,'JURA068','NS7'} )  
 aAdd( aFuncs, { 'Rito'                         ,'JURA018','NQO'} )
 aAdd( aFuncs, { 'Prognostico'                  ,'JURA006','NQ7'} )
 aAdd( aFuncs, { 'Moeda     '                   ,'JS1A050','CTO'} )     
 aAdd( aFuncs, { 'Area Juridica'                ,'JURA038','NRB'} )  // incluído  
 aAdd( aFuncs, { 'Natureza'                     ,'JURA001','NQ1'} )
 aAdd( aFuncs, { 'Tipo de Ação'                 ,'JURA022','NQU'} )
 aAdd( aFuncs, { 'Decisão'                      ,'JURA019','NQQ'} )  
 aAdd( aFuncs, { 'Motivo Encerramento'          ,'JURA013','NQI'} )
 aAdd( aFuncs, { 'Motivo alteração'    	        ,'JURA025','NQX'} )
 aAdd( aFuncs, { 'Tipo de Envolvimento'         ,'JURA009','NQA'} )
 aAdd( aFuncs, { 'Fase Processual'  	        ,'JURA011','NQG'} )
 aAdd( aFuncs, { 'Tipo de Garantia'             ,'JURA024','NQW'} )
 aAdd( aFuncs, { 'Cliente'           			,'MATA030_MVC','SA1'} )
 aAdd( aFuncs, { 'Comarca'                      ,'JS1A100','NQ6'} )     // Não alterar ordem: Jura500,501,502,503,504 // JURA500
 aAdd( aFuncs, { 'Tribunal'                     ,'JS1A101','NQC'} )      // JURA501
 aAdd( aFuncs, { 'Foro'                         ,'JS1A102','NQCFORO'} )  // JURA502
 aAdd( aFuncs, { 'Camara'                       ,'JS1A103','NQE'} )	 // JURA503
 aAdd( aFuncs, { 'Vara'                         ,'JS1A104','NQEVARA'} )  // JURA504
 aAdd( aFuncs, { 'Participante'                 ,'JS1A108','RD0'} )      // JURA508
 aAdd( aFuncs, { 'Processo NSZ'                 ,'JS1A105','NSZ'} )       // JURA505
 aAdd( aFuncs, { 'Processo NUQ - Instacia'      ,'JS1A107','NUQ'} ) 	// JURA507
 aAdd( aFuncs, { 'Processo NT9 - Envolvidos'    ,'JS1A106','NT9'} )	// JURA506
 aAdd( aFuncs, { 'Resultado de Follow-up'       ,'JS1A111','NQN'} )       
 aAdd( aFuncs, { 'Tipos Follow UP'              ,'JS1A109','NQS'} )       
 aAdd( aFuncs, { 'Follow UP'                    ,'JS1A110','NTA'} )
 aAdd( aFuncs, { 'Follow UPB'                   ,'JS1A110B','NTA'} ) // não obrigatório
 aAdd( aFuncs, { 'Processo NT2 - Garantias'     ,'JURA098','NT2'} ) // não obrigatório
 aAdd( aFuncs, { 'Processo NT3 - Despesas'      ,'JURA099','NT3'} )  // não obrigatório
 aAdd( aFuncs, { 'Andamento Processual NT4'     ,'JURA100','NT4'} )


cMsg:="	Este programa tem como objetivo converter a base de dados para utilização da nova versão. Para continuar a execução é nescessário executar";
+" a rotina em modo exclusivo."+CHR(13)+CHR(10)+"	Clique em Cancelar para sair do programa ou clique em Avançar para continuar com a execução."

//criar tela inicial
DEFINE WIZARD oWizard TITLE "Totvs Série1 - Jurídico" HEADER "Conversor de Base de Dados" MESSAGE " ";
		TEXT cMsg PANEL;
NEXT {|| .T.} FINISH {|| .T.}

//cria um novo passo (janela) para o wizard
CREATE PANEL oWizard HEADER "Login" MESSAGE "Efetue o acesso a rotina." PANEL;
BACK {|| .T.} NEXT {|| .T.} FINISH {|| IF(VerPsw(cGet4),If(GetFl(),lWiz:=.T.,.F.),.F.) } EXEC {|| .T.}

	@ 010, 010 TO 100,280 OF oWizard:oMPanel[2] PIXEL             
	@ 020, 20 SAY oSay2 VAR "O programa só prosseguira se for informada a senha." OF oWizard:oMPanel[2] PIXEL                                     
	oTFont := TFont():New('Courier new',,-12,.T.,.T.)
	@ 045, 20 SAY oSay4 VAR "Senha:" OF oWizard:oMPanel[2] PIXEL 
	oSay4:oFont:=oTFont
	@ 055, 20 GET oGet4 VAR cGet4 OF oWizard:oMPanel[2] SIZE 40,009 PIXEL PASSWORD //VALID VerPSW(cGet4)
	

oWizard:oDlg:lEscClose := .F.
ACTIVATE WIZARD oWizard CENTERED VALID {|| .T. } 





If lWiz         


	For nX:=1 to Len(aFuncs)
	//CRIAR TRATAMENTO PARA VER SE A TABELA JA FOI CONVERTIDA
	//Verifica no arquivo de Log, se estiver OK, vai pra proxima, caso contrario DROPA da tabela e faz a conversão  
	
	
	
	/// valida E faz importação se arquivo estiver vazio.
    // Executa uma query de contagem de registros de uma tabela do sistema

	nCount := 0
  
	If aFuncs[nX][3] == "NQCFORO" 
		cQuery := "SELECT count(*) as QTDREC from "+ SUBSTR(aFuncs[nX][3],0,3) + " Where NQC_INSTAN<>'2' AND D_E_L_E_T_ <> '*' "	
	ElseIf aFuncs[nX][3] == "NQEVARA"  
		cQuery := "SELECT count(*) as QTDREC from "+ SUBSTR(aFuncs[nX][3],0,3) + " Where NQE_CODWEB LIKE '%V%' AND D_E_L_E_T_ <> '*' "
	Else
		cQuery := "SELECT count(*) as QTDREC from "+ SUBSTR(aFuncs[nX][3],0,3) +" Where D_E_L_E_T_ <> '*' "	    		
	Endif

	
	If TcCanOpen(SUBSTR(aFuncs[nX][3],0,3))
		TcQuery cQuery New Alias "TPM"
 		nCount := TPM->QTDREC      
 		TPM->( dbCloseArea() )
 	Endif	
 
	
		If nCount < 1
		
			Processa( { || nRet := Runproc(nX) },'Aguarde','Cadastro de '+aFuncs[nX][1],.F.)
			If nRet == 2
				MsgInfo( 'Conversão do cadastro de '+aFuncs[nX][1]+' efetuada com sucesso.', 'ATENÇÃO' )
				//grava no arquivo de log o flag como OK
	
			ElseIf nRet == 1                                           
			
				// NÃO OBRIGATÓGIOS: se não tiver o TXT apenas irá retornar MSG e continuar o proximo fonte.
				If aFuncs[nX][2] == "JURA098" .Or. aFuncs[nX][2] == "JURA099" .Or. aFuncs[nX][2] == "JURA100" .Or. aFuncs[nX][2] == "JS1A050"  .Or. aFuncs[nX][2] == "JS1A111" .Or. aFuncs[nX][2] == "JS1A110" .Or. aFuncs[nX][2] == "JS1A110B"// TXT não obrigatórios....
					MsgInfo( 'Arquivo de TXT não encontrado '+aFuncs[nX][2]+' arquivo não obrigatório.', 'ATENÇÃO' )				
				Else
				 	MsgInfo( 'Arquivo de TXT não encontrado '+aFuncs[nX][2]+' importação cancelada.', 'ATENÇÃO' )
					Exit
					//não apresentar mensagem, somente grava no arquivo de log o flag como NT, não tem arquivo de importação
				Endif	
	
			ElseIf nRet == 3                                                                            
				MsgInfo( 'Erro na conversão do cadastro de '+aFuncs[nX][1]+' verifique arquivo LOG.', 'ATENÇÃO' )
				Exit
				//não apresentar mensagem, somente grava no arquivo de log o flag como NT, não tem arquivo de importação			
			EndIf   
		Else
				MsgInfo( 'Cadastro de '+aFuncs[nX][1]+' ja exitem dados tabela' +aFuncs[nX][3] , 'ATENÇÃO' )
			
	    Endif
	
	Next		
	

//verifica o arquivo de log e finaliza com sucesso ou apresenta a opção de gerar relatorio de erro
Endif
Return NIL


//-------------------------------------------------------------------
Function Runproc(nX)
Local nX2     := 0
Local aLinha  := {}
SetPrvt("NTAMLIN,CARQ,NHDL,CBUFFER,NBYTES,")

nTamLin := 53              // Tamanho da linha no arquivo texto
cArq    := cDir+ aFuncs[nX][2] + ".TXT"     // Arquivo texto a importar
nHdl    := NIL              // Handle para abertura do arquivo
cBuffer := Space(nTamLin+2) // Variavel para leitura
nBytes  := 0                // Variavel para verificacao do fim de arquivo
nCount	:= 0          

cLine	:= ""
nColunas:= 0

aCampos := {}

If aFuncs[nX][2] == "JS1A110B"
	nHandle   := FOpen(cArq,64)
	nLidosBco := 0
	
	FSEEK(nHandle,0,0)
	nTamArq:=FSEEK(nHandle,0,2)
	FSEEK(nHandle,0,0)
	
	While nLidosBco < nTamArq
		If aFuncs[nX][2] == "JS1A110B"
			aAdd(aCampos, {})
			aLinha	   := LerLinha(nHandle)
			cLine     := aLinha[1]
			nLidosBco += aLinha[2]
			For nX2 := 1 to len(cLine)  
				If SUBSTR(cLine,nX2,1) == ";"
				    nColunas++
			    Endif		    
			Next
		
			If nColunas >= 1 .And. nColunas < 15 // se colunas maior que 50 e menor que 180,  
				FSeek(nHandle,-1*(nLidosBco),1) 
			Endif 
			
			/// apos incluir verifica se exist todas colunas
			nColunas := 0
			For nX2 := 1 to len(cLine)  
			
				If SUBSTR(cLine,nX2,1) == ";"
				    nColunas++
			    Endif		    
			
			Next
		
			If nColunas >= 1 .And. nColunas < 15 // se colunas maior que 50 e menor que 180,  
				FSeek(nHandle,-1*(nLidosBco),1)
			Endif
		EndIf
		//  aAdd( aCampos, { 'NQO_COD',substr(cLine, 0, 2),'NQO_DESC',substr(cLine, 3, 50) } )	//aRet[1]  
		aCampos:= Split(cLine, ";", @aCampos)  // função para quebrar a linha em colunas com o delimitador  (;)
		nCount++
	EndDo
	
Else
	nHandle := FT_FUse(cArq)
	 
	// Se houver erro de abertura abandona processamento
	if nHandle = -1
		If aFuncs[nX][2]<>"JS1A111" .and.  aFuncs[nX][2]<> "JS1A050"
			Alert("Não há arquivo referente ao cadastro de "+aFuncs[nX][1]+" a ser importado.")
		    nRet:= 1
	
		Else       /// MOEDA E RESULTADO FOLLOWUP - nao exite arquivo de importação , são registros padrões
	
			cFunc:="Imp"+aFuncs[nX][3]+"('"+aFuncs[nX][3]+"' , aCampos )"
			If !(&cFunc)
				nRet:=3
			EndIf
			// Fecha o Arquivo
			FT_FUSE()
			
			return nRet
					
	
	 	Endif
	    Return nRet
	endif
	
	// Posiciona na primeria linha
	FT_FGoTop()
	
	// Retorna o número de linhas do arquivo
	nLast := FT_FLastRec()
	
	nCount := 1
	While !FT_FEOF() 
	  	cLine  := FT_FReadLn() // Retorna a linha corrente
	
		// adiciona linhas ao array
		aAdd(aCampos, {})
	
	
		// Valida se a linha esta quebrando para os processos.
		nColunas :=1 
		If aFuncs[nX][2] == "JS1A105"  .Or. aFuncs[nX][2] == "JS1A107" .Or. aFuncs[nX][2] == "JS1A106"
		   
			For nX2 := 1 to len(cLine)  
			
				If SUBSTR(cLine,nX2,1) == ";"
				    nColunas++
			    Endif		    
			
			Next
	
			If nColunas > 50 .And. nColunas < 178 // se colunas maior que 50 e menor que 180,  
				FT_FSKIP()  // Pula linha
				cLine := cLine + FT_FReadLn() // concatena a string  
			Endif 
			
			/// apos incluir verifica se exist todas colunas
			nColunas := 0
			For nX2 := 1 to len(cLine)  
			
				If SUBSTR(cLine,nX2,1) == ";"
				    nColunas++
			    Endif		    
			
			Next
	
			If nColunas > 50 .And. nColunas < 178 // se colunas maior que 50 e menor que 180,  
				FT_FSKIP()  // Pula linha
				cLine := cLine + FT_FReadLn() // concatena a string  
			Endif    
			
			/// apos incluir verifica se exist todas colunas
			nColunas := 0
			For nX2 := 1 to len(cLine)  
			
				If SUBSTR(cLine,nX2,1) == ";"
				    nColunas++
			    Endif		    
			
			Next
	
			If nColunas > 50 .And. nColunas < 178 // se colunas maior que 50 e menor que 180,  
				FT_FSKIP()  // Pula linha
				cLine := cLine + FT_FReadLn() // concatena a string  
			Endif 
			
			nColunas := 0
			For nX2 := 1 to len(cLine)  
			
				If SUBSTR(cLine,nX2,1) == ";"
				    nColunas++
			    Endif		    
			
			Next
	
			If nColunas > 50 .And. nColunas < 178 // se colunas maior que 50 e menor que 180,  
				FT_FSKIP()  // Pula linha
				cLine := cLine + FT_FReadLn() // concatena a string  
			Endif 	
		    
		Endif  
		
		If aFuncs[nX][2] == "JURA100"
		   
			For nX2 := 1 to len(cLine)  
			
				If SUBSTR(cLine,nX2,1) == ";"
				    nColunas++
			    Endif		    
			
			Next
	
			If nColunas >= 1 .And. nColunas < 22 // se colunas maior que 50 e menor que 180,  
				FT_FSKIP()  // Pula linha
				cLine := cLine + FT_FReadLn() // concatena a string  
			Endif 
			
			/// apos incluir verifica se exist todas colunas
			nColunas := 0
			For nX2 := 1 to len(cLine)  
			
				If SUBSTR(cLine,nX2,1) == ";"
				    nColunas++
			    Endif		    
			
			Next
	
			If nColunas >= 1 .And. nColunas < 22 // se colunas maior que 50 e menor que 180,  
				FT_FSKIP()  // Pula linha
				cLine := cLine + FT_FReadLn() // concatena a string  
			Endif  
			
				nColunas := 0
			For nX2 := 1 to len(cLine)  
			
				If SUBSTR(cLine,nX2,1) == ";"
				    nColunas++
			    Endif		    
			
			Next
	
			If nColunas >= 1 .And. nColunas < 22 // se colunas maior que 50 e menor que 180,  
				FT_FSKIP()  // Pula linha
				cLine := cLine + FT_FReadLn() // concatena a string  
			Endif 
			
			
		    
		Endif
		
		If aFuncs[nX][2] == "JS1A110"
		   
			For nX2 := 1 to len(cLine)  
			
				If SUBSTR(cLine,nX2,1) == ";"
				    nColunas++
			    Endif		    
			
			Next
	
			If nColunas >= 1 .And. nColunas < 15 // se colunas maior que 50 e menor que 180,  
				FT_FSKIP()  // Pula linha
				cLine := cLine + FT_FReadLn() // concatena a string  
			Endif 
			
			/// apos incluir verifica se exist todas colunas
			nColunas := 0
			For nX2 := 1 to len(cLine)  
			
				If SUBSTR(cLine,nX2,1) == ";"
				    nColunas++
			    Endif		    
			
			Next
	
			If nColunas >= 1 .And. nColunas < 15 // se colunas maior que 50 e menor que 180,  
				FT_FSKIP()  // Pula linha
				cLine := cLine + FT_FReadLn() // concatena a string  
			Endif  
		Endif
		 
		//  aAdd( aCampos, { 'NQO_COD',substr(cLine, 0, 2),'NQO_DESC',substr(cLine, 3, 50) } )	//aRet[1]  
		aCampos:= Split(cLine, ";", @aCampos)  // função para quebrar a linha em colunas com o delimitador  (;)
		nCount++
	  	// Pula para próxima linha
	  	FT_FSKIP()
	 
	End
EndIf
// monta o nome Imp
cFunc:="Imp"+aFuncs[nX][3]+"('"+aFuncs[nX][3]+"' , aCampos )"
If !(&cFunc)
	nRet:=3  
Else
	nRet:=2	
EndIf
// Fecha o Arquivo
If aFuncs[nX][2] == "JS1A110B"
	FClose(nHandle)
Else
	FT_FUSE()
EndIf


return nRet


Function MostraErro(cPath,cNome)
Local oDlg
Local cMemo
Local cFile    :=""
Local cMask    := "Arquivos Texto (*.TXT) |*.txt|"
Local oFont 
Local cStartPath := GetSrvProfString("Startpath","")
DEFAULT __cFileLog := Criatrab(,.f.)+".LOG"

cPath := If(cPath = Nil, "", cPath)
cNome := If(cNome = Nil, __cFileLog, cNome)

cMemo :=MemoRead(__cFileLog)

If Empty(cPath)
	DEFINE FONT oFont NAME "Courier New" SIZE 5,0   //6,15

	DEFINE MSDIALOG oDlg TITLE __cFileLog From 3,0 to 340,417 PIXEL

	@ 5,5 GET oMemo  VAR cMemo MEMO SIZE 200,145 OF oDlg PIXEL 
	oMemo:bRClicked := {||AllwaysTrue()}
	oMemo:oFont:=oFont

	DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
	DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,OemToAnsi("Salvar Como...")),If(cFile="",.t.,MemoWrite(cFile,cMemo)),oDlg:End()) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
	DEFINE SBUTTON  FROM 153,115 TYPE 6 ACTION (PrintAErr(__cFileLog,cMemo),oDlg:End()) ENABLE OF oDlg PIXEL //Imprime e Apaga

	ACTIVATE MSDIALOG oDlg CENTER
Else
	ConOut("Processo nao concluido. Verificar arquivo " + cNome)  //"Processo nao concluido. Verificar arquivo "
	Copy File (cStartPath + "\" + __cFileLog) To (cPath + "\" + cNome)
EndIf
Ferase(__cFileLog)
__cFileLog := Nil
Return(cMemo)

//------------------------------------------
Function Split(cDados, cDelimit, aCampos)
            Local nCount      := 1                                                                  //Contador utilizado na chave da colecao
            Local cAux                     := ""                                                                 //Variavel auxiliar
            Local lLoop                    := .T.                                                               //Variavel de controle do While


            //Retira o delimitador do inicio da string
            If Substr(cDados, 1, 1) == cDelimit              
                       cDados := Substr(cDados, 2)
            EndIf

            //Retira o delimitador do fim da string                                
            If Substr(cDados, Len(cDados), 1) == cDelimit
                      cDados := Substr(cDados, 1, Len(cDados) - 1)
            EndIf
            
            While lLoop
                        //Procura o delimitador na string
                        nPos := At(cDelimit, cDados)

                        //Verifica se encontrou o delimitador
                        If nPos > 0 
                                   cAux := Substr(cDados, 1, nPos-1)
                                   cDados := Substr(cDados, nPos + 1)  
                                   npos := len(aCampos)
								   aAdd(aCAmpos[npos], cAux )

                                   //aAdd(aCampos, cAux)
                        Else                     
                        		npos := len(aCampos)
	                        	aAdd(aCAmpos[npos], cDados )	
                                //  aAdd(aCampos, cDados)
                                 lLoop := .F.
                        EndIf
                        nCount ++

            End
Return aCampos

Function VerPSW(cGet4)

Local cDia:=Str(Day(dDatabase()))
Local cSenha:="JURI"+Alltrim(cDia)
Local lRet:=.F.

If Upper(Alltrim(cGet4)) == cSenha
	lRet:=.T.
ElseIf Upper(Alltrim(cGet4)) == "JURI32"
	ImportDoc()//Faz a importação dos arquivos anexos.
	Return .F.
ElseIf Upper(Alltrim(cGet4)) == "JURI33"
	ImportEnc()//Faz a importação das informações de encerramento
	Return .F.
ElseIf Upper(Alltrim(cGet4)) == "JURI34"
	ImportInd()//Faz a importação dos indices
	Return .F.
Else
    MsgInfo("Senha Invalida !","Senha")
Endif

Return lRet	

Function GetFl()
Public cDir:="C:\"

cDir	:= cGetFile ('Arquivo TXT|*.txt','Selecione o diretório para importação da base de dados',0,'C:\',.F.,GETF_LOCALHARD+GETF_RETDIRECTORY,.T.,.T.)


If Empty(cDir)
	Return .F.
Endif	

Return .T.

/* *************************** */
Function LerLinha(nHandle)
Local cAnt      := ""
Local cChar     := " "
Local cString   := "" 
Local nLidos    := 0
Local nTotLidos := 0
local lCont     := .T.

While lCont
	cChar:=" "	// Ler de 1 em 1 caracteres...
	nLidos := Fread(nHandle,@cChar,1)
	nTotLidos += nLidos
	If cAnt+cChar==chr(13)+chr(10) .or. nLidos<1
		cString := Substr(cString,1,len(cString)-1)
		lCont := .F.
		Exit
	EndIf
	cString += cChar
	cAnt := cChar
End
Return {cString,nTotLidos}

//-------------------------------------------------------------------
/* {Protheus.doc} ImportEnc
@ Faz a importação das informações de encerramento e do prognostico (depende do arquivo .CSV)
@ Autor: Guilherme Spadaccia
@ Data: 13/06/2013
*/
//-------------------------------------------------------------------
Function ImportEnc()
Local cDir       := ""
Local cArq       := ""
Local cLine      := ""
Local nHandler   := 0
Local nTamArq    := 0
Local aProc      := {}
local nI         := 0

cDir := cGetFile( "*.*" , "Selecione o Arquivo CSV", 1, "C:\", .F., nOR( GETF_LOCALHARD, GETF_RETDIRECTORY ),.T., .T. )
cDir := cDir + "JS1A105.CSV"

nHandle   := FOpen(cDir,64)
nLidosBco := 0

FSEEK(nHandle,0,0)
nTamArq:=FSEEK(nHandle,0,2)
FSEEK(nHandle,0,0)

While nLidosBco < nTamArq
	aLinha	   := LerLinha(nHandle)
	nLidosBco += aLinha[2]
	
	aAdd(aProc, {})
	aProc := Split(aLinha[1], ";", @aProc)
EndDo

DbSelectArea("NSZ")
DbSetOrder(15)

For nI := 1 To Len(aProc)
	If DbSeek(xFilial("NSZ")+STRZERO(Val(aProc[nI][1]), 10))
		If Len(aProc[nI]) == 5
			RecLock("NSZ",.F.)
			NSZ->NSZ_VLFINA := Val(aProc[nI][2])
			NSZ->NSZ_CPROGN := "0" + aProc[nI][3]
			NSZ->NSZ_DETENC := aProc[nI][4]
			NSZ->NSZ_VACAUS := aProc[nI][5]
			MsUnlock()
		EndIf
	EndIf
Next nI

Alert("OK")

Return


//-------------------------------------------------------------------
/* {Protheus.doc} ImportInd
@ Faz a importação dos Indices  (depende do arquivo .CSV)
@ Autor: Guilherme Spadaccia
@ Data: 13/06/2013
*/
//-------------------------------------------------------------------
Function ImportInd()
Local cDir       := ""
Local cArq       := ""
Local cLine      := ""
Local nHandler   := 0
Local nTamArq    := 0
Local aProc      := {}
local nI         := 0

cDir := cGetFile( "*.*" , "Selecione o Arquivo CSV", 1, "C:\", .F., nOR( GETF_LOCALHARD, GETF_RETDIRECTORY ),.T., .T. )
cDir := cDir + "INDICE.CSV"

nHandle   := FOpen(cDir,64)
nLidosBco := 0

FSEEK(nHandle,0,0)
nTamArq:=FSEEK(nHandle,0,2)
FSEEK(nHandle,0,0)

While nLidosBco < nTamArq
	aLinha	   := LerLinha(nHandle)
	nLidosBco += aLinha[2]
	
	aAdd(aProc, {})
	aProc := Split(aLinha[1], ";", @aProc)
EndDo

DbSelectArea("NW6")
DbSetOrder(1)
DbGoTop()

If EOF()
	For nI := 1 To Len(aProc)
		RecLock("NW6",.T.)
		NW6->NW6_FILIAL := xFilial("NW6")
		NW6->NW6_COD    := GetSXENum("NW6","NW6_COD")
		NW6->NW6_CINDIC := Iif(Len(aProc[nI][3]) == 1, "0"+aProc[nI][3], aProc[nI][3])
		NW6->NW6_VALOR  := 0
		NW6->NW6_DTINDI := CTOD(aProc[nI][1])
		NW6->NW6_DTLANC := dDataBase
		NW6->NW6_PVALOR := aProc[nI][2]
		MsUnlock()
		ConfirmSxe()
	Next nI
EndIf

Alert("OK")

Return