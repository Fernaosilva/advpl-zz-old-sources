#Include "Protheus.ch"    
#Include "Acaa150.ch"
#Include "Fileio.ch"

#Define DEF_DTFASE	2
#Define DEF_CODGAB	7


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcaa150   บAutor  ณCesar A. Bianchi    บ Data ณ  18/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessamento do Gabarito. Calcula a nota e a classificacao บฑฑ
ฑฑบ          ณdo candidato conforme suas opcoes de cursos e de acordo     บฑฑ
ฑฑบ          ณcom o peso de casa disciplina.                              บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACAA150()                                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAGE - Processo Seletivo                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณCesarBianchiณ18.10.08ณ151907ณRotina recebeu grandes modificacoes para  ณฑฑ
ฑฑณ            ณ		ณ	   ณadequacao a melhoria de PS com agendamentoณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Acaa150
Private lAgenda 	:= ACUPD32()  							//Flag para controlar se possui a melhoria do PS c/ agendamento UPDGE32
Private lConIns 	:= .F.									//Flag para verificar se controla a numeracao Inscriacao De/Ate
Private aAreaPe 	:= {}									//Array para controlar as areas em aberto antes da execucao do Ponto. Ent

Private lExistJDP := TCCanOpen(RetSqlName("JDP")) // Verifica se a tabela JDP existe
Private lExistJH9 := TCCanOpen(RetSqlName("JH9")) // Verifica se a tabela JH9 existe

//:Variaveis gerais para o processamento
Private cCodPro 	:= Space(TamSx3('JA6_CODIGO')[1])  		//Cod Processo Seletivo
Private cCodFas 	:= Space(TamSx3('JAI_FASE')[1])	   		//Cod Fase
Private cInscDe 	:= Space(TamSx3('JA1_CODINS')[1])  		//Cod Inscricao De.
Private cInscAt 	:= Space(TamSx3('JA1_CODINS')[1])  		//Cod Inscricao Ate.
Private dData   	:= CTOD('  /  /    ')			   		//Data da Fase	
Private cAgenda		:= ''									//Variavel de controle para liberar os campos Hora De/Ate
Private cHoraI  	:= ''       							//Hora inicio do PS selecionaod
Private cHoraF  	:= ''      		 						//Hora Fim do PS selecionado
Private cForca  	:= ''       							//Forca Recalculo SIM/NAO
Private cConIns 	:= ''									//Controla nro inscricao SIM/NAO
Private lForca      := .F.									//Flag para controle do combo Forca Recalculo  
Private cPath   	:= GetMv("MV_RELT")               		//Diretorio default dos relatorios gerados em disco
Private cNomeArq 	:= "Ac150Log"                     		//Nome do arquivo de log
Private cExtArq  	:= ".##R"                         		//Extensao default microsiga para arquivos de relatorio
Private cArquivo 	:= cPath + cNomeArq + cExtArq     		//Caminho completo + extensao do arquivo de log
Private cQuery 		:= ""                                   //Variavel auxiliar para elaboracao de queries
//:Variaveis dos objetos graficos
Private oDlgWiz1                                            //Objeto grafico tipo "Dialog"
Private oDlgWiz2                                            //Objeto grafico tipo "Dialog"
Private oBox1                                               //Objeto grafico tipo "Box" do oDlg1
Private oBox2                                               //Objeto grafico tipo "Box" do oDlg2
Private oSayWiz1                                            //Objeto grafico tipo "Say" - Tela Wiz1
Private oSayPS                                              //Objeto grafico tipo "Say" - Cod Ps
Private oSayAge                                             //Objeto grafico tipo "Say" - Ps com agendamento
Private oSayFas                                            	//Objeto grafico tipo "Say" - Cod Fas
Private oSayDt                                              //Objeto grafico tipo "Say" - Data Prova
Private oSayHri                                             //Objeto grafico tipo "Say" - Hora Inicial
Private oSayHrf                                             //Objeto grafico tipo "Say" - Hora Final
Private oSayFor                                             //Objeto grafico tipo "Say" - Forca Recalculo
Private oSayIns                                             //Objeto grafico tipo "Say" - Controla Inscricao
Private oSayIde                                             //Objeto grafico tipo "Say" - Cod. Inscricao De:
Private oSayIat                                             //Objeto grafico tipo "Say" - Cod. Inscricao Ate:
Private oGetPs                                              //Objeto grafico tipo "Get" - Cod Ps
Private oGetFas                                             //Objeto grafico tipo "Get" - Cod Fase
Private oGetDt                                              //Objeto grafico tipo "Get" - Data da Prova
Private oGetHri                                             //Objeto grafico tipo "Get" - Hora Inicial
Private oGetHrf                                             //Objeto grafico tipo "Get" - Hora Final
Private oGetIde                                             //Objeto grafico tipo "Get" - Cod. Inscricao De
Private oGetIAt                                             //Objeto grafico tipo "Get" - Cod. Inscricao Ate
Private oCmbAge                                             //Objeto grafico tipo "Combo" - Ps com agendamento
Private oCmbFor                                             //Objeto grafico tipo "Combo" - Forca Recalculo
Private oCmbIns                                             //Objeto grafico tipo "Combo" - Controla Cod. Inscricao
Private oBtn1                                               //Objeto grafico tipo "Button" - Botao 1
Private oBtn2                                               //Objeto grafico tipo "Button" - Botao 2 
Private oBtn3												//Objeto grafico tipo "Button" - Botao 3
Private oBtn4                  								//Objeto grafico tipo "Button" - Botao 4
Private lLog150 := .F.

 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()

     
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAjuste do dicionario de dadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AjustaSx()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe a interface tipo Wizard                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If A150Wizard()
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui o arquivo de log.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if File(cArquivo)
		fErase(cArquivo)
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณInicia o processamento do gabaritoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	Aca150Proc()
Endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA150WizardบAutor  ณCesar A. Bianchi    บ Data ณ  17/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta a interface tipo wizard p/ guiar o usuario no processoบฑฑ
ฑฑบ          ณde execucao da rotina de "Processamento de Gabaritos" Substiบฑฑ
ฑฑบ          ณtuido do tipo "Pergunte" original na funcao anterior ao re- บฑฑ
ฑฑบ          ณdesenvolvimento.  										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Processo Seletivo                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A150Wizard()
Local nPasso    := 0
Local aYesNo    := {'',STR0021,STR0020}	//Array NAO/SIM para auxilio nos objetos do tipo comboBox	
Local lRet      := .F.     		   		//Flag Utilizado para o retorno da funcao de wizard


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se possui a updge32 (melhoria PS com agendamento)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lAgenda
	cHoraI := Space(TamSx3('JAI_HRNDE')[1])
	cHoraF := Space(TamSx3('JAI_HRNATE')[1])
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta os objetos de interface grafica da wizard1         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
                                                          
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFormulario Principal, tipo "wizard" - Objeto oDlgWiz1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgWiz1:= MSDIALOG():Create()
oDlgWiz1:cName     := "oDlgWiz1"
oDlgWiz1:cCaption  := STR0001 //Processamento de gabaritos.
oDlgWiz1:nLeft     := 270
oDlgWiz1:nTop      := 280
oDlgWiz1:nWidth    := 500
oDlgWiz1:nHeight   := 200
oDlgWiz1:lShowHint := .F.
oDlgWiz1:lCentered := .F.
          
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBox do formulario oDlgWiz1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBox1:= TGROUP():Create(oDlgWiz1)
oBox1:cName 	   := "oBox1"
oBox1:cCaption     := ""
oBox1:nLeft 	   := 15
oBox1:nTop  	   := 15
oBox1:nWidth 	   := 465
oBox1:nHeight 	   := 110
oBox1:lShowHint    := .F.
oBox1:lReadOnly    := .F.
oBox1:Align        := 0
oBox1:lVisibleControl := .T.   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRotulos do formulario oDlgWiz1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayWiz1:= TSAY():Create(oDlgWiz1)
oSayWiz1:cName		:= "oSayWiz1"
oSayWiz1:cCaption 	:= STR0022 + STR0023 + STR0024 
oSayWiz1:nLeft 		:= 20
oSayWiz1:nTop 		:= 25
oSayWiz1:nWidth 	:= 450
oSayWiz1:nHeight 	:= 75
oSayWiz1:lShowHint 	:= .F.
oSayWiz1:lReadOnly 	:= .F.
oSayWiz1:Align 		:= 0
oSayWiz1:lVisibleControl := .T.
oSayWiz1:lWordWrap 	  	 := .F.
oSayWiz1:lTransparent 	 := .F.   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBotao "Cancelar" do formulario oDlgWiz1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtn1:= TButton():Create(oDlgWiz1)
oBtn1:cName 	:= "oBtn1"
oBtn1:cCaption 	:= STR0026 //Cancelar
oBtn1:nLeft 	:= 410
oBtn1:nTop  	:= 135
oBtn1:nHeight 	:= 25
oBtn1:nWidth 	:= 70
oBtn1:lShowHint := .F.
oBtn1:lReadOnly := .F.
oBtn1:Align 	:= 0
oBtn1:bAction 	:= {||( oDlgWiz1:End(), nPasso := 0 )}  
                                            
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBotao "Avancar" do objeto oDlgWiz1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtn2:= TButton():Create(oDlgWiz1)
oBtn2:cName 	:= "oBtn2"
oBtn2:cCaption 	:= STR0025 //Avancar
oBtn2:nLeft 	:= 335
oBtn2:nTop  	:= 135
oBtn2:nHeight 	:= 25
oBtn2:nWidth 	:= 70
oBtn2:lShowHint := .F.
oBtn2:lReadOnly := .F.
oBtn2:Align 	:= 0
oBtn2:bAction 	:= {||( oDlgWiz1:End(), nPasso := 1 )}  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe a tela 01 apos termino de montagem dos componetesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgWiz1:Activate()  
      

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ       Monta os objetos de interface grafica do Formulario 02            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFormulario de parametros da Wizardณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgWiz2:= MSDIALOG():Create()
oDlgWiz2:cName     := "oDlgWiz2"
oDlgWiz2:cCaption  := STR0001 //Processamento de Chamadas.
oDlgWiz2:nLeft     := 300
oDlgWiz2:nTop      := 250
oDlgWiz2:nWidth    := 370
oDlgWiz2:nHeight   := 360
oDlgWiz2:lShowHint := .F.
oDlgWiz2:lCentered := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBox do formulario oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBox2:= TGROUP():Create(oDlgWiz2)
oBox2:cName 	   := "oBox2"
oBox2:cCaption     := STR0027 //"Defina os parametros do Processo Seletivo a ser executado: "
oBox2:nLeft 	   := 15
oBox2:nTop  	   := 15
oBox2:nWidth 	   := 340
oBox2:nHeight 	   := 270
oBox2:lShowHint    := .F.
oBox2:lReadOnly    := .F.
oBox2:Align        := 0
oBox2:lVisibleControl := .T.  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Say "Cod PS" do oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayPS:= TSAY():Create(oDlgWiz2)
oSayPS:cName		:= "oSayPS"
oSayPS:cCaption 	:= STR0028 //Cod PS
oSayPS:nLeft 		:= 25
oSayPS:nTop 		:= 40
oSayPS:nWidth 		:= 100
oSayPS:nHeight 		:= 15
oSayPS:lShowHint 	:= .F.
oSayPS:lReadOnly 	:= .F.
oSayPS:Align 		:= 0
oSayPS:lVisibleControl 	 := .T.
oSayPS:lWordWrap 	  	 := .F.
oSayPS:lTransparent 	 := .F.  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Say - "PS Agendado" do oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayAge:= TSAY():Create(oDlgWiz2)
oSayAge:cName		:= "oSayAge"
oSayAge:cCaption 	:= STR0031 //Ps Agendado ?
oSayAge:nLeft 		:= 180
oSayAge:nTop 		:= 40
oSayAge:nWidth 		:= 150
oSayAge:nHeight 	:= 15
oSayAge:lShowHint 	:= .F.
oSayAge:lReadOnly 	:= .F.
oSayAge:Align 		:= 0
oSayAge:lVisibleControl  := .T.
oSayAge:lWordWrap 	  	 := .F.
oSayAge:lTransparent 	 := .F.  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Say - "Fase" do oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayFas:= TSAY():Create(oDlgWiz2)
oSayFas:cName		:= "oSayFas"
oSayFas:cCaption 	:= STR0029 //Fase
oSayFas:nLeft 		:= 25
oSayFas:nTop 		:= 80
oSayFas:nWidth 		:= 100
oSayFas:nHeight 	:= 15
oSayFas:lShowHint 	:= .F.
oSayFas:lReadOnly 	:= .F.
oSayFas:Align 		:= 0
oSayFas:lVisibleControl  := .T.
oSayFas:lWordWrap 	  	 := .F.
oSayFas:lTransparent 	 := .F.  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Say - "Data" do oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayDt:= TSAY():Create(oDlgWiz2)
oSayDt:cName		:= "oSayDt"
oSayDt:cCaption 	:= STR0030 //Data:
oSayDt:nLeft 		:= 180
oSayDt:nTop 		:= 80
oSayDt:nWidth 		:= 100
oSayDt:nHeight 		:= 15
oSayDt:lShowHint 	:= .F.
oSayDt:lReadOnly 	:= .F.
oSayDt:Align 		:= 0
oSayDt:lVisibleControl  := .T.
oSayDt:lWordWrap 	  	 := .F.
oSayDt:lTransparent 	 := .F.  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Say - "Hora De: " do oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayHri:= TSAY():Create(oDlgWiz2)
oSayHri:cName		:= "oSayHri"
oSayHri:cCaption 	:= STR0032  //Hora De:
oSayHri:nLeft 		:= 25
oSayHri:nTop 		:= 120
oSayHri:nWidth 		:= 100
oSayHri:nHeight 	:= 15
oSayHri:lShowHint 	:= .F.
oSayHri:lReadOnly 	:= .F.
oSayHri:Align 		:= 0
oSayHri:lVisibleControl  := .T.
oSayHri:lWordWrap 	  	 := .F.
oSayHri:lTransparent 	 := .F.      

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Say - "Hora Ate" do oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayHrf:= TSAY():Create(oDlgWiz2)
oSayHrf:cName		:= "oSayHrf"
oSayHrf:cCaption 	:= STR0033 //Hora Ate
oSayHrf:nLeft 		:= 180
oSayHrf:nTop 		:= 120
oSayHrf:nWidth 		:= 100
oSayHrf:nHeight 	:= 15
oSayHrf:lShowHint 	:= .F.
oSayHrf:lReadOnly 	:= .F.
oSayHrf:Align 		:= 0
oSayHrf:lVisibleControl  := .T.
oSayHrf:lWordWrap 	  	 := .F.
oSayHrf:lTransparent 	 := .F.  
                        
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Say - "Forca Rec " do oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayFor:= TSAY():Create(oDlgWiz2)
oSayFor:cName		:= "oSayHri"
oSayFor:cCaption 	:= STR0034 //Forca Rec.
oSayFor:nLeft 		:= 25
oSayFor:nTop 		:= 160
oSayFor:nWidth 		:= 100
oSayFor:nHeight 	:= 15
oSayFor:lShowHint 	:= .F.
oSayFor:lReadOnly 	:= .F.
oSayFor:Align 		:= 0
oSayFor:lVisibleControl  := .T.
oSayFor:lWordWrap 	  	 := .F.
oSayFor:lTransparent 	 := .F.   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Say - "Controla Inscricao" do oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayIns:= TSAY():Create(oDlgWiz2)
oSayIns:cName		:= "oSayIns"
oSayIns:cCaption 	:= STR0035 //Cont. Nro Chamada
oSayIns:nLeft 		:= 180
oSayIns:nTop 		:= 160
oSayIns:nWidth 		:= 100
oSayIns:nHeight 	:= 15
oSayIns:lShowHint 	:= .F.
oSayIns:lReadOnly 	:= .F.
oSayIns:Align 		:= 0
oSayIns:lVisibleControl  := .T.
oSayIns:lWordWrap 	  	 := .F.
oSayIns:lTransparent 	 := .F.   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Say - "Inscricao De" ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayIde:= TSAY():Create(oDlgWiz2)
oSayIde:cName		:= "oSayIde"
oSayIde:cCaption 	:= STR0036 //"Cod. Inscricao De:"
oSayIde:nLeft 		:= 25
oSayIde:nTop 		:= 200
oSayIde:nWidth 		:= 100
oSayIde:nHeight 	:= 15
oSayIde:lShowHint 	:= .F.
oSayIde:lReadOnly 	:= .F.
oSayIde:Align 		:= 0
oSayIde:lVisibleControl  := .T.
oSayIde:lWordWrap 	  	 := .F.
oSayIde:lTransparent 	 := .F.   
                               
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Say - "Inscricao Ate"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayIAt:= TSAY():Create(oDlgWiz2)
oSayIAt:cName		:= "oSayIAt"
oSayIAt:cCaption 	:= STR0037 //"Cod. Inscricao Ate:"
oSayIAt:nLeft 		:= 25
oSayIAt:nTop 		:= 240
oSayIAt:nWidth 		:= 150
oSayIAt:nHeight 	:= 15
oSayIAt:lShowHint 	:= .F.
oSayIAt:lReadOnly 	:= .F.
oSayIAt:Align 		:= 0
oSayIAt:lVisibleControl  := .T.
oSayIAt:lWordWrap 	  	 := .F.
oSayIAt:lTransparent 	 := .F.   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Get - "Cod PS" ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetPS:= TGET():Create(oDlgWiz2)
oGetPS:cName 	 := "oGetPS"
oGetPS:nLeft 	 := 95
oGetPS:nTop 	 := 38
oGetPS:nWidth 	 := 70
oGetPS:nHeight 	 := 19
oGetPS:lShowHint := .F.
oGetPS:lReadOnly := .F.
oGetPS:Align 	 := 0
oGetPS:lVisibleControl := .T.
oGetPS:lPassword := .F.
oGetPS:lHasButton:= .F. 
oGetPS:cVariable := "cCodPro"
oGetPS:cF3       := "J01"
oGetPS:bSetGet 	 := {|u| If(PCount()>0,cCodPro:=u,cCodPro) }
oGetPS:Picture   := PesqPict("JA6","JA6_CODIGO")
oGetPS:bWhen     := {|| .T.} 
oGetPs:bChange   := {|| A150Change(1)} 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto ComboBox "PS Agendado" ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oCmbAge:= TCOMBOBOX():Create(oDlgWiz2)
oCmbAge:cName 	  := "oCmbAge"
oCmbAge:nLeft 	  := 280
oCmbAge:nTop 	  := 38
oCmbAge:nWidth 	  := 60
oCmbAge:nHeight   := 21
oCmbAge:lShowHint := .F.
oCmbAge:lReadOnly := .F.
oCmbAge:Align 	  := 0
oCmbAge:cVariable := "cAgenda"
oCmbAge:bSetGet   := {|u| If(PCount()>0,cAgenda:=u,cAgenda) }
oCmbAge:lVisibleControl := .T.
oCmbAge:aItems    := aYesNo  
oCmbAge:bWhen     := {|| .F.} 
oCmbAge:bChange   := {|| A150Change(2)}
oCmbAge:bValid 	  := {|| iif(oCmbAge:nAt == 3 .and. !lAgenda,.F.,.T.)}
oCmbAge:nAt       := iif(lAgenda,3,2)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Get - "Fase"   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู   
oGetFas:= TGET():Create(oDlgWiz2)
oGetFas:cName 	  := "oGetFas"
oGetFas:nLeft 	  := 95
oGetFas:nTop 	  := 78
oGetFas:nWidth 	  := 70
oGetFas:nHeight   := 19
oGetFas:lShowHint := .F.
oGetFas:lReadOnly := .F.
oGetFas:Align 	  := 0
oGetFas:lVisibleControl := .T.
oGetFas:lPassword := .F.
oGetFas:lHasButton:= .F. 
oGetFas:cVariable := "cCodFas"
oGetFas:cF3       := "J02B"
oGetFas:bSetGet   := {|u| If(PCount()>0,cCodFas:=u,cCodFas) }
oGetFas:Picture   := PesqPict("JAI","JAI_FASE")
oGetFas:bWhen     := {|| A150When(3)}
oGetFas:bChange   := {|| A150Change(3)}
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Get - "Data"   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู   
oGetDt:= TGET():Create(oDlgWiz2)
oGetDt:cName 	  := "oGetDt"
oGetDt:nLeft 	  := 240
oGetDt:nTop 	  := 78
oGetDt:nWidth 	  := 100
oGetDt:nHeight   := 19
oGetDt:lShowHint := .F.
oGetDt:lReadOnly := .F.
oGetDt:Align 	  := 0
oGetDt:lVisibleControl := .T.
oGetDt:lPassword := .F.
oGetDt:lHasButton:= .F. 
oGetDt:cVariable := "dData"
oGetDt:cF3       := "J02C"
oGetDt:bSetGet   := {|u| If(PCount()>0,dData:=u,dData) }
oGetDt:Picture   := PesqPict("JAI","JAI_DTNOR")
oGetDt:bWhen     := {|| A150When(4)} 
oGetDt:bChange   := {|| A150Change(4)}
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Get - "Hora De"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู   
oGetHri:= TGET():Create(oDlgWiz2)
oGetHri:cName 	  := "oGetHri"
oGetHri:nLeft 	  := 85
oGetHri:nTop 	  := 118
oGetHri:nWidth 	  := 80
oGetHri:nHeight   := 19
oGetHri:lShowHint := .F.
oGetHri:lReadOnly := .F.
oGetHri:Align 	  := 0
oGetHri:lVisibleControl := .T.
oGetHri:lPassword := .F.
oGetHri:lHasButton:= .F. 
oGetHri:cVariable := "cHoraI"
oGetHri:cF3       := "J02D"
oGetHri:bSetGet   := {|u| If(PCount()>0,cHoraI:=u,cHoraI) }
oGetHri:Picture   := iif(lAgenda,PesqPict("JAI","JAI_HRNDE"),"@!")
oGetHri:bWhen     := {|| A150When(5)}
oGetHri:bChange   := {|| A150Change(5)}         

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Get - "Hora Ate"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู   
oGetHrf:= TGET():Create(oDlgWiz2)
oGetHrf:cName 	  := "oGetHrf"
oGetHrf:nLeft 	  := 250
oGetHrf:nTop 	  := 118
oGetHrf:nWidth 	  := 90
oGetHrf:nHeight   := 19
oGetHrf:lShowHint := .F.
oGetHrf:lReadOnly := .F.
oGetHrf:Align 	  := 0
oGetHrf:lVisibleControl := .T.
oGetHrf:lPassword := .F.
oGetHrf:lHasButton:= .F. 
oGetHrf:cVariable := "cHoraF"
oGetHrf:cF3       := "J02E"
oGetHrf:bSetGet   := {|u| If(PCount()>0,cHoraF:=u,cHoraF) }
oGetHrf:Picture   := iif(lAgenda,PesqPict("JAI","JAI_HRNATE"),"@!")
oGetHrf:bWhen     := {|| A150When(6)} 
oGetHrf:bChange   := {|| A150Change(6)}               
                            
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Combo - "Forca Recalculo"  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                  
oCmbFor:= TCOMBOBOX():Create(oDlgWiz2)
oCmbFor:cName 	  := "oCmbFor"
oCmbFor:nLeft 	  := 110
oCmbFor:nTop 	  := 158
oCmbFor:nWidth 	  := 56
oCmbFor:nHeight   := 21
oCmbFor:lShowHint := .F.
oCmbFor:lReadOnly := .F.
oCmbFor:Align 	  := 0
oCmbFor:cVariable := "cForca"
oCmbFor:bSetGet   := {|u| If(PCount()>0,cForca:=u,cForca) }
oCmbFor:lVisibleControl := .T.
oCmbFor:aItems    := aYesNo   
oCmbFor:bWhen     := {|| A150When(7)} 
oCmbFor:bChange   := {|| lForca := iif(oCmbFor:nAt == 3,.T.,.F. ) }          
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Combo - "Cont. Nro Chamada"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                  
oCmbIns:= TCOMBOBOX():Create(oDlgWiz2)
oCmbIns:cName 	  := "oCmbIns"
oCmbIns:nLeft 	  := 280
oCmbIns:nTop 	  := 158
oCmbIns:nWidth 	  := 59
oCmbIns:nHeight   := 21
oCmbIns:lShowHint := .F.
oCmbIns:lReadOnly := .F.
oCmbIns:Align 	  := 0
oCmbIns:cVariable := "cConIns"
oCmbIns:bSetGet   := {|u| If(PCount()>0,cConIns:=u,cConIns) }
oCmbIns:lVisibleControl := .T.
oCmbIns:aItems    := aYesNo   
oCmbIns:bWhen     := {|| A150When(8)} 
oCmbIns:bChange   := {|| lConIns := oCmbIns:nAt == 3 } 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Get - "Cod Ins De:"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู   
oGetIde:= TGET():Create(oDlgWiz2)
oGetIde:cName 	  := "oGetIde"
oGetIde:nLeft 	  := 150
oGetIde:nTop 	  := 198
oGetIde:nWidth 	  := 190
oGetIde:nHeight   := 19
oGetIde:lShowHint := .F.
oGetIde:lReadOnly := .F.
oGetIde:Align 	  := 0
oGetIde:lVisibleControl := .T.
oGetIde:lPassword := .F.
oGetIde:lHasButton:= .F. 
oGetIde:cVariable := "cInscDe"
oGetIde:cF3       := "JA1003"
oGetIde:bSetGet   := {|u| If(PCount()>0,cInscDe:=u,cInscDe) }
oGetIde:Picture   := PesqPict("JA1","JA1_CODINS")
oGetIde:bWhen     := {|| A150When(9)} 
oGetIde:bChange   := {|| A150Change(11)}    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Get - "Cod Ins Ate"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetIAt:= TGET():Create(oDlgWiz2)
oGetIAt:cName 	  := "oGetIAt"
oGetIAt:nLeft 	  := 150
oGetIAt:nTop 	  := 238
oGetIAt:nWidth 	  := 190
oGetIAt:nHeight   := 19
oGetIAt:lShowHint := .F.
oGetIAt:lReadOnly := .F.
oGetIAt:Align 	  := 0
oGetIAt:lVisibleControl := .T.
oGetIAt:lPassword := .F.
oGetIAt:lHasButton:= .F. 
oGetIAt:cVariable := "cInscAt"
oGetIAt:cF3       := "JA1003"
oGetIAt:bSetGet   := {|u| If(PCount()>0,cInscAt:=u,cInscAt) }
oGetIAt:Picture   := PesqPict("JA1","JA1_CODINS")
oGetIAt:bWhen     := {|| A150When(10)} 
oGetIAt:bValid    := {|| val(cInscDe) <= val(cInscAt)} 
                             
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBotao "Cancelar" do objeto oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtn3:= TButton():Create(oDlgWiz2)
oBtn3:cName 	:= "oBtn3"
oBtn3:cCaption 	:= STR0026 //Cancelar
oBtn3:nLeft 	:= 283
oBtn3:nTop  	:= 295
oBtn3:nHeight 	:= 25
oBtn3:nWidth 	:= 70
oBtn3:lShowHint := .F.
oBtn3:lReadOnly := .F.
oBtn3:Align 	:= 0
oBtn3:bAction 	:= {||( oDlgWiz2:End(), nPasso := 0 )}  
                                            
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBotao "Iniciar" do objeto oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtn4:= TButton():Create(oDlgWiz2)
oBtn4:cName 	:= "oBtn4"
oBtn4:cCaption 	:= STR0038 //Iniciar
oBtn4:nLeft 	:= 207
oBtn4:nTop  	:= 295
oBtn4:nHeight 	:= 25
oBtn4:nWidth 	:= 70
oBtn4:lShowHint := .F.
oBtn4:lReadOnly := .F.
oBtn4:Align 	:= 0
oBtn4:bAction 	:= {|| nPasso := 3,oDlgWiz2:End() }  
       
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณControle da navegacao pela wizardณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if nPasso == 1
	oDlgWiz2:Activate()
 	lRet := iif(nPasso == 3,.T.,.F.)
else
	lRet := .F.
endif

Return lRet
                                                                      
     
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA150When  บAutor  ณCesar A. Bianchi    บ Data ณ  17/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao do tipo "When" que realiza a liberacao/bloqueio da   บฑฑ
ฑฑบ          ณedicao das gets e comboBox da oDlzWiz2. Valida sempre consi-บฑฑ
ฑฑบ          ณdeirando o campo anterior.                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A150When(nCampo)
Local lRet :=  .F.


dbSelectArea('JAI')
JAI->(dbSetOrder(1))
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFaz uma validacao especifica para cada campo da wizard ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//::PS C/ Agendamento
if nCampo == 2  
	lRet := lAgenda .and. !Empty(cCodPro) .and. JAI->(dbSeek(xFilial('JAI')+PADR(cCodPro,TamSX3("JA8_CODIGO")[1]))) 
	 		
//::Fase	
elseif nCampo == 3		
    if lAgenda
    	lRet := !Empty(cCodPro) .and. !Empty(cAgenda) .and. JAI->(dbSeek(xFilial('JAI')+ PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) ))
    else
        lRet := !Empty(cCodPro) .and. JAI->(dbSeek(xFilial('JAI')+PADR(cCodPro,TamSX3("JA8_CODIGO")[1]))) 
    endif
            
//::Data    
elseif nCampo == 4		
    lRet := !Empty(cCodFas) .and. JAI->(dbSeek(xFilial('JAI')+ PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) + PADR(cCodFas, TamSx3("JA8_FASE")[1]) ))

//::Hora De
elseif nCampo == 5		
	lRet := lAgenda .and. oCmbAge:nAt == 3 .and. !Empty(dData) .and. A150DTVAL()

//::Hora Ate
elseif nCampo == 6		
	lRet := lAgenda .and. oCmbAge:nAt == 3 .and. !Empty(cHoraI) .and. A150HRVAL(1)       
		          
//::Forca Recalculo
elseif nCampo == 7		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se ja rodou processamento antes para esta fase/data/hora. ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(dData) .and. A150RecVal()
		lRet := .T.
    else
        lRet := .F.
        oCmbFor:nAt := 2 //Nao
        oCmbFor:Refresh()    
    endif

//::Controla nro chamada
elseif nCampo == 8
	if lAgenda
		lRet := !Empty(cHoraF)
	else
		lRet := !Empty(dData)
    endif

//::Num Inscri. De	
elseif nCampo == 9
    lRet := iif(oCmbIns:nAt == 3,.T.,.F.)
    dbSelectArea('JA1')
                  
//::Num Inscri. Ate.    
elseif nCampo == 10
    lRet := iif(oCmbIns:nAt == 3,.T.,.F.) .and. !Empty(cInscDe) .and. alltrim(JA1->(Posicione('JA1',1,xFilial('JA1')+cInscDe,"JA1_PROSEL"))) == alltrim(cCodPro)
    
endif

Return lRet
  
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA150ChangeบAutor  ณCesar A. Bianchi    บ Data ณ  17/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza as consequencias da alteracao de um campo presente  บฑฑ
ฑฑบ          ณna Wizard oDlgWiz2. Limpa todas as variaveis dos objetos    บฑฑ 
ฑฑบ          ณsucessores ao campo modificado.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Processo Seletivo                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A150Change(nCampo)

//::Cod Processo Seletivo
if nCampo == 1
	dData  := CTOD("  /  /    ")
	if lAgenda
   		cHoraI := Space(TamSx3('JAI_HRNDE')[1])
   		cHoraF := Space(TamSx3('JAI_HRNATE')[1])
	endif                                      
	oCmbFor:nAt := 1
	cForca  := ""
	lForca := .F.
    oCmbIns:nAt := 2
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1])
    
//::PS c/ Agendamento
elseif nCampo == 2                           
	cCodFas := Space(TamSx3('JAI_FASE')[1])		
	dData  := CTOD("  /  /    ")
	if lAgenda
   		cHoraI := Space(TamSx3('JAI_HRNDE')[1])
   		cHoraF := Space(TamSx3('JAI_HRNATE')[1])
	endif                                      
	cForca  := ""
	lForca := .F.
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1]) 

//::Fase	
elseif nCampo == 3
	dData  := CTOD("  /  /    ")
	if lAgenda
   		cHoraI := Space(TamSx3('JAI_HRNDE')[1])
   		cHoraF := Space(TamSx3('JAI_HRNATE')[1])
	endif                                      
	oCmbFor:nAt := 1
	cForca  := ""
	lForca := .F.
    oCmbIns:nAt := 2
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1]) 
    
//::Data	
elseif nCampo == 4
	if lAgenda
   		cHoraI := Space(TamSx3('JAI_HRNDE')[1])
   		cHoraF := Space(TamSx3('JAI_HRNATE')[1])
	endif                                      
	oCmbFor:nAt := 1
	cForca  := ""
	lForca := .F.
    oCmbIns:nAt := 2
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1])
    
//::Hora De    		
elseif nCampo == 5
	if lAgenda
   		cHoraF := Space(TamSx3('JAI_HRNATE')[1])
	endif                                      
	oCmbFor:nAt := 1
	cForca  := ""
	lForca := .F.
    oCmbIns:nAt := 2
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1])
    
//::Hora Ate    
elseif nCampo == 6
	oCmbFor:nAt := 1
	cForca  := ""
	lForca := .F.
    oCmbIns:nAt := 2
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1])
	 
//::Forca Recalculo
elseif nCampo == 7
   	oCmbIns:nAt := 2
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1])

//::Controle Nro Chamada
elseif nCampo == 8
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1])

//::Cod Insc. De
elseif nCampo == 9
    cInsAte := Space(TamSx3('JA1_CODINS')[1])
    
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA150DTVAL บAutor  ณCesar A. Bianchi    บ Data ณ  18/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a data digitada na wizard do Processamento de Gabaritบฑฑ
ฑฑบ          ณSomente para ambientes que possuem a UPDGE32                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Processo Seletivo                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A150DtVal()
Local lRet 		:= .F.  		//Flag de retorno da funcao
                                                      
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca a data na JAI correspondente a este PSณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JAI') + " JAI "
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "' "
cQuery += " 	AND JAI.JAI_CODIGO = '" + cCodPro + "' " 
cQuery += " 	AND JAI.JAI_FASE = '" + cCodFas + "' " 
cQuery += " 	AND JAI.JAI_DTNOR = '" + dtos(dData) + "' " 
cQuery += " 	AND JAI.D_E_L_E_T_ <> '*' "  
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
lRet := iif(TCQ->TOTAL > 0,.T.,.F.)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe a data for invalida, manda o foco para a get "Data" novamenteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !lRet .and. !empty(dtos(dData))
	oGetDt:SetFocus()
endif
     
Return lRet       

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA150HrVal บAutor  ณCesar A. Bianchi    บ Data ณ  18/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a hora De/Ate digitada na wizard do Processamento de บฑฑ
ฑฑบ          ณGabaritos. Somente para ambientes que possuem a UPDGE32.    บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ          ณSe nOpcx igual a um, valida somente hora inicial. Se igual aบฑฑ
ฑฑบ          ณdois valida a hora inicial e final, pois podem existir Fasesบฑฑ
ฑฑบ          ณdo PS iniciando em horarios iguais e terminando em horarios บฑฑ 
ฑฑบ          ณdiferentes.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Processo Seletivo                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A150HrVal(nOpcx)
Local lRet   := .F.			//Flag de controle para o retorno da funcao
         
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca pela hora digitada na JAI correspondente ao PSณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JAI') + " JAI "
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "' "
cQuery += " 	AND JAI.JAI_CODIGO = '" + cCodPro + "' " 
cQuery += " 	AND JAI.JAI_FASE = '" + cCodFas + "' " 
cQuery += " 	AND JAI.JAI_DTNOR = '" + dtos(dData) + "' " 
cQuery += " 	AND JAI.JAI_HRNDE = '" + cHorai + "' " 
if nOpcx == 2
    cQuery += " AND JAI.JAI_HRNATE = '" + cHoraf + "' " 	
endif 
cQuery += " 	AND JAI.D_E_L_E_T_ <> '*' "  
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
lRet := iif(TCQ->TOTAL > 0,.T.,.F.)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)	
         
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCaso a hora digitada seja invalida, retorna o foco para o campoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !lRet .and. nOpcx == 1
     oGetHrI:SetFocus()
elseif !lRet .and. nOpcx == 2
     oGetHrF:SetFocus()
endif

Return lRet
 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA150RecValบAutor  ณCesar A. Bianchi    บ Data ณ  18/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se habilita ou nao a opcao "Forca Recalculo" conformeบฑฑ
ฑฑบ          ณparametros e historico de processamentos anteriores.        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A150RecVal()
Local lRet   	:= .F.				//Flag de controle para o retorno da funcao
Local aArea		:= getArea()
                      
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTrava o cursor do mouse.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorWait()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se a Fase/Data/hora ja foi processadaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JAI') + " JAI " 
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "'"
cQuery += " 	AND JAI.JAI_CODIGO = '" + cCodPro + "'" 
cQuery += " 	AND JAI.JAI_FASE = '" + cCodFas + "'"
cQuery += " 	AND JAI.JAI_DTNOR = '" + dtos(dData) + "'"
if lAgenda
	cQuery += " AND JAI.JAI_HRNDE = '" + cHoraI + "'"
	cQuery += " AND JAI.JAI_HRNATE = '" + cHoraf + "'"
endif
cQuery += " 	AND JAI.JAI_STATUS = '1' " 
cQuery += " 	AND JAI.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
lRet := iif(TCQ->TOTAL > 0,.T.,.F.)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLibera Cursor do mouseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorArrow()
RestArea(aArea)

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca150ProcบAutor  ณCesar A. Bianchi    บ Data ณ  20/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessamento do Gabarito                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณAca150Proc()				                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Processo Seletivo                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Aca150Proc()
  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณControla se a data da prova eh maior que a data atual ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if A150DtPrv()
	Aviso(STR0039,STR0051,{STR0026})
	Return
endif
  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se ja rodou este gabarito antes e nao tem forca Recณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if AC150PrExe()
    Aviso(STR0039,STR0050,{STR0043})
    Return
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se esta utilizando Forca Rec. com cand. matriculadoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lForca .and. A150MatAlu()
   	Aviso(STR0039,STR0040 + STR0041 + STR0042,{STR0043})
 	Return
elseif lForca .and. !A150MatAlu()

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExibe msg de Alerta ao usuario, pedindo confirmacao do forca recalculoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	if Aviso(STR0039,STR0044 + STR0045,{STR0043,STR0046}) == 2
	   	Processa({|| AC150Reset() })
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณExecuta o processamentoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Processa({|| Aca150Prtp() })
	endif
elseif !lForca .and. !A150MatAlu()
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExecuta o processamentoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Processa({|| Aca150Prtp()  })		
endif
	
Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC150PrExeบAutor  ณCesar A. Bianchi    บ Data ณ  21/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o usuario esta tentando executar o processamentoบฑฑ
ฑฑบ          ณde gabaritos sem forca recalculo, para um ps ja executado.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Processo Seletivo                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function AC150PrExe()
Local lRet := .F.

if !lForca
	cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JAI') + " JAI "
	cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "'"
	cQuery += " 	AND JAI.JAI_CODIGO = '" + cCodPro + "'"
	cQuery += " 	AND JAI.JAI_FASE = '"	+ cCodFas + "'"
	cQuery += "		AND JAI.JAI_DTNOR = '"  + dtos(dData) + "'"
	if lAgenda
		cQuery += " 	AND JAI.JAI_HRNDE  = '" + cHoraI + "'"
		cQuery += " 	AND JAI.JAI_HRNATE = '" + cHoraF + "'"
	endif
	cQuery += " AND JAI.JAI_STATUS = '1'"
	cQuery += " AND JAI.D_E_L_E_T_ <> '*'"
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
	lRet := iif(TCQ->TOTAL>0,.T.,.F.)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA150DtPrv บAutor  ณCesar A. Bianchi    บ Data ณ  18/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFUNCAO GENERICA que verifica se a data atual eh menor que a บฑฑ
ฑฑบ          ณdata de prova da fase escolhida para processamento.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Processo Seletivo                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A150DtPrv()
Local lRet   := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta query na JAI para comparar datasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JAI') + " JAI "
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "'"
cQuery += " 	AND JAI.JAI_CODIGO = '" + cCodPro + "'" 
cQuery += "		AND JAI.JAI_FASE = '" + cCodFas + "'" 
cQuery += " 	AND (JAI.JAI_DTNOR > '" + dtos(dDatabase) + "' OR JAI.JAI_DTIGB > '" + dtos(dDatabase) + "')"
if lAgenda
	cQuery += "	AND JAI.JAI_HRNDE = '" + cHoraI + "'"
	cQuery += " AND JAI.JAI_HRNATE = '" + cHoraF + "'"
endif
cQuery += " 	AND JAI.D_E_L_E_T_ = ' ' "            
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
lRet := iif(TCQ->TOTAL > 0,.T.,.F.)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)

Return lRet
    
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC150ResetบAutor  ณCesar A. Bianchi    บ Data ณ  20/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณReinicia o Processamento de chamadas, caso o parametro      บฑฑ
ฑฑบ          ณ"Forca Recalculo" seja igual a SIM. Redefine os campos:     บฑฑ
ฑฑบ          ณJA1_STATUS, JAX_STATUS, JAV_POSICA, JAV_POSIPR, JAV_CHAMAD, บฑฑ
ฑฑบ          ณJAV_STATUS, JAV_PROCES, JA7_VAGPRE, JA7_VAGLIV.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณA funcao original foi escrita utilizando queries com UPDATE,บฑฑ
ฑฑบ          ณporem, em alguns casos isto pode resultar em uma transacao  บฑฑ
ฑฑบ          ณque envolva muitos registros, e isto pode ocasionar estouro บฑฑ
ฑฑบ          ณdo tamanho maximo permitido do log de transacoes configuradoบฑฑ
ฑฑบ          ณatraves do SGDB. Desta forma, toda a funcao foi transformadaบฑฑ
ฑฑบ          ณutilizando-se RecLock, pois alguns clientes possuem o SGBD  บฑฑ
ฑฑบ          ณmal configurado.					                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AC150Reset()
Local aArea    := getArea()       	//Controle da area aberta
Local cQuery   := ""              	//Variavel para elaboracao de queries/areas
Local cStatAnt := A150StaAnt()    	//Contem o status do candidato antes do proc. de chamadas (Free, etc)

if lForca 
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMarca no arquivo de log que utilizou forca recalculo igual a SIMณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Acalog(cArquivo,Dtoc(date())+" "+Time()+" Processamento de gabaritos executado com 'For็a Recalculo' igual a SIM")
	Acalog(cArquivo,Dtoc(date())+" "+Time()+" Reiniciando cแlculos, ordena็๕es e classificacao de todos os candidatos que comp๕e o PS")
	lLog150 := .T.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta a regua de processamentoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := "SELECT COUNT(*) TOTAL FROM "
	cQuery += retsqlname('JA1') + " JA1 "
	cQuery += " WHERE   JA1.JA1_FILIAL = '" + xFilial('JA1') + "'" 
	cQuery += " 	AND JA1.JA1_PROSEL = '" + cCodPro + "'"
	cQuery += "  	AND JA1.JA1_STATUS NOT IN ('05','06','10') "   //Candidatos aptos a participaram
	cQuery += " 	AND JA1.D_E_L_E_T_ = '' " 
	cQuery := ChangeQuery(cQuery)
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .F.)
	ProcRegua(QRY->TOTAL)
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSeleciona areas e seta indicesณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea('JA1')
	JA1->(dbSetOrder(1))                                                    
	dbSelectArea('JAV')
	JAV->(dbSetOrder(1))
	dbSelectArea('JAX')
	JAX->(dbSetOrder(1))
	dbSelectArea('JA7')
	JA7->(dbSetOrder(1))
	dbSelectArea('JB4')
	JB4->(dbSetOrder(1))
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSeleciona os candidatos a reiniciarณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := "SELECT DISTINCT JA1.JA1_CODINS CODCAN FROM " 
	cQuery += retsqlname('JA1') + " JA1, " + retsqlname('JAV') + " JAV "
	cQuery += " WHERE   JA1.JA1_FILIAL = '" + xFilial('JA1') + "'" 
	cQuery += " 	AND JAV.JAV_FILIAL = '" + xFilial('JAV') + "'" 
	cQuery += " 	AND JAV.JAV_CODPRO = '" + cCodPro + "'"
	cQuery += " 	AND JAV.JAV_CODFAS = '" + cCodFas + "'" 
	cQuery += " 	AND JAV.JAV_CODCAN = JA1.JA1_CODINS "
	cQuery += " 	AND JAV.JAV_DTFASE = '" + DTOS(dData) + "' " 
	cQuery += " 	AND JAV.JAV_DTFASE = '" + DTOS(dData) + "' " 
	if lAgenda
    	 cQuery += " 	AND JAV.JAV_HIFASE = '" + cHoraI + "' " 
	     cQuery += " 	AND JAV.JAV_HFFASE = '" + cHoraF + "' " 
	endif
	cQuery += "  	AND JA1.JA1_STATUS NOT IN ('05','06','10') "   //Candidatos aptos a participaram
	cQuery += " 	AND JA1.D_E_L_E_T_ = '' " 
	cQuery += " 	AND JAV.D_E_L_E_T_ = '' "
	cQuery += " 	ORDER BY JA1.JA1_CODINS ASC " 
	cQuery := ChangeQuery(cQuery)
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .F.)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCorrige os registros de todos os candidatos selecionadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
	While QRY->(!Eof()) 	
		if JA1->(dbSeek(xFilial('JA1')+ QRY->CODCAN))
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCorrige a JA1 deste candidatoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
			RecLock('JA1',.F.)
			JA1->JA1_STATUS := cStatAnt				
			JA1->(msUnlock())
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCorrige a JAV deste candidatoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if JAV->(dbSeek(xFilial('JAV')+JA1->JA1_CODINS + PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) + PADR(cCodFas, TamSx3("JA8_FASE")[1]) ))
				While alltrim(JAV->JAV_CODCAN) == alltrim(JA1->JA1_CODINS)
					RecLock('JAV',.F.)
					JAV->JAV_POSICA := 0
					JAV->JAV_PONTUA := 0
					JAV->JAV_CHAMAD := ' '
					JAV->JAV_STATUS := ' ' 
					if JAV->(FieldPos('JAV_POSIPR'))>0
						JAV->JAV_POSIPR = 0
					endif
					JAV->(msUnlock())
					JAV->(dbSkip())
				EndDo
			endif
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCorrige a JAX deste candidatoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if JAX->(dbSeek(xFilial('JAX')+JA1->JA1_CODINS))
			     While alltrim(JAX->JAX_CODCAN) == alltrim(JA1->JA1_CODINS)
					RecLock('JAX',.F.)
					JAX->JAX_STATUS := '03'
					JAX->(msUnlock())
					JAX->(dbSkip())
			     EndDo
			endif
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCorrige a JB4 deste candidatoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If JB4->(dbSeek(xFilial('JB4')+PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) + PADR(cCodFas, TamSx3("JA8_FASE")[1]) + JA1->JA1_CODINS))
				While alltrim(JB4->JB4_CODCAN) == alltrim(JA1->JA1_CODINS)
					RecLock('JB4',.F.)
					JB4->JB4_PONTUA := 0
					JB4->(msUnlock())
					JB4->(dbSkip())
				EndDo
			endif
			
		Endif    
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณIncrementa regua e pula para proximo candidatoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		IncProc(STR0047 + cCodPro)
		QRY->(dbSkip()) 
	endDo
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCorrige os registros da JA7ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
	if JA7->(dbSeek(xFilial('JA7') + PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) ))
		While JA7->(!Eof())
			RecLock('JA7',.F.)
			JA7->JA7_VAGPRE := 0
			JA7->JA7_VAGLIV := JA7->JA7_NUMVAG
			JA7->(msUnlock())
			JA7->(dbSkip())	
			IncProc(STR0047 + cCodPro)
		EndDo
	endif		
endif

RestArea(aArea)	
Return  
   
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA150StaAntบAutor  ณCesar A. Bianchi    บ Data ณ  14/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFUNCAO GENERICA que retorna o status anterior do candidato, บฑฑ
ฑฑบ          ณantes do processamento de chamadas. (Conf. Free, Inscricao  บฑฑ
ฑฑบ          ณPaga, etc.												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A150StaAnt()
Local aArea  := getArea()
Local cRet   := ''

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se o processo seletivo eh free.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('JA6')
JA6->(dbSetOrder(1))
if JA6->(dbSeek(xFilial('JA6')+PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) )) 
	if JA6->JA6_VALOR = 0
	    cRet := '04' //Inscricao Free Confirmada.
	else
		cRet := '03' //Inscricao Paga
	endif
endif
	
RestArea(aArea)
Return cRet
    
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA150MatAtuบAutor  ณCesar A. Bianchi    บ Data ณ  14/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFUNCAO GENERICA que verifica se possui algum candidato ja   บฑฑ
ฑฑบ          ณmatriculado antes de realizar o reprocessamento atraves do  บฑฑ
ฑฑบ          ณparametro "Forca Recalculo" 								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A150MatAlu()
Local lRet   := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se possui algum candidato ja matriculado JA2_PROSEL ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JA2') + " JA2 "
cQuery += " WHERE JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
cQuery += " 	AND JA2.JA2_PROSEL = '" + cCodPro + "'" 
cQuery += " 	AND JA2.D_E_L_E_T_ = ' ' " 
cQuery := ChangeQuery(cQuery)                         
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQL",.F.,.F.)
lRet := SQL->TOTAL > 0
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca150ProcบAutor  ณRicardo Gon็alves   บ Data ณ  10/07/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessamento do Gabarito                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณAca150Proc( ExpC1, ExpC2 )                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Codigo do Processo Seletivo                         บฑฑ
ฑฑบ          ณExpC2 - Codigo da Fase                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa150                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Aca150Prtp()
Local cGabarito		:= Space(TamSX3("JAL_CODIGO")[1])
Local cPath			:= GetMv('MV_RELT')
Local aPesoTot		:= {}
Local aDisciplina 	:= {}
Local aCursos		:= {}
Local aGabarito 	:= {}
Local aCodGab		:= {}
Local nPos          := 0
Local nPos2			:= 0
Local nAcerto 		:= 0
Local lFechaPS   	:= .T.
Local lProcessou  	:= .F.
Local aJAM			:= {}
Local aJAN			:= {}
Local nQue			:= 0
Local nQueRes		:= 0
Local nMax			:= 0
Local nMin			:= 0
Local nInd			:= 0
Local cCandidato  	:= ""
Local cTimeIni    	:= Time()
Local nContAux 		:= 0             
Local lac150MED 	:= ExistBlock("AC150MED")                  
Local lCenem		:= JA1->( FieldPos("JA1_CENEM") ) > 0 //Variavel logica que verificara se existe o campo JA1->JA1_CENEM

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona todos os gabaritos que a fase possui no array aCodGabณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT DISTINCT JAI.JAI_CODGAB CODGAB FROM " + retsqlname('JAI') + " JAI "
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "'"
cQuery += " 	AND JAI.JAI_CODIGO = '" + cCodPro + "'" 
cQuery += "		AND JAI.JAI_FASE = '" + cCodFas + "'" 
cQuery += " 	AND JAI.JAI_DTNOR = '" + dtos(dData) + "'"
if lAgenda
	cQuery += "	AND JAI.JAI_HRNDE = '" + cHoraI + "'"
	cQuery += " AND JAI.JAI_HRNATE = '" + cHoraF + "'"
endif
cQuery += " 	AND JAI.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
            
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona os gabaritos existentes no array aCodGabณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While TCQ->(!Eof())
	AAdd(aCodGab, TCQ->CODGAB )
	TCQ->(dbSkip())
Enddo
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPara cada gabarito, alimenta o array aJAMณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nInd := 1 to Len( aCodGab )
		
   	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAlimentando array com todas as quest๕es possํveis para o gabarito selecionadoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	dbSelectArea('JAM')
	cQuery:= "SELECT JAM_FILIAL, JAM_CODGAB, JAM_CODDIS, JAM_CODQUE, JAM_PESO "
	If JAM->( FieldPos( "JAM_ANULA" ) ) > 0
		cQuery+= ", JAM_ANULA "
	EndIf			
	cQuery+= " FROM " + RetSqlName("JAM")
	cQuery+= " WHERE JAM_FILIAL  = '" + xFilial("JAM") + "'"
	cQuery+= "   AND JAM_CODGAB  = '" + aCodGab[nInd] + "'"
	cQuery+= "   AND D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)		
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
	
	While TCQ->(!Eof())
		If	JAM->( FieldPos( "JAM_ANULA" ) ) > 0
			Aadd( aJAM,{TCQ->JAM_FILIAL + TCQ->JAM_CODGAB + TCQ->JAM_CODDIS + TCQ->JAM_CODQUE, TCQ->JAM_PESO, TCQ->JAM_ANULA})
		Else
			Aadd( aJAM,{TCQ->JAM_FILIAL + TCQ->JAM_CODGAB + TCQ->JAM_CODDIS + TCQ->JAM_CODQUE, TCQ->JAM_PESO})	
		EndIf
		TCQ->(dbSkip())
	EndDo
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)					

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAlimentando array com todas as quest๕es e respostas possํveis para o gabarito selecionadoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := "SELECT JAN_FILIAL, JAN_CODGAB, JAN_CODQUE, JAN_CODRES, JAN_PERC "
	cQuery += " FROM " + RetSqlName("JAN")
	cQuery += " WHERE JAN_FILIAL  = '" + xFilial("JAN") + "'"
	cQuery += "   AND JAN_CODGAB  = '" + aCodGab[nInd] + "'"
	cQuery += "   AND D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
	
  	While TCQ->(!Eof())
		Aadd( aJAN, {TCQ->JAN_FILIAL + TCQ->JAN_CODGAB + TCQ->JAN_CODQUE + TCQ->JAN_CODRES, TCQ->JAN_PERC} )
		TCQ->(dbSkip())
	EndDo	
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil) 
			
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEstrutura da array aCursos - Unidimensional                              ณ
	//ณฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤณ
	//ณ[1] - Codigo do Curso                                                    ณ
	//ณ[2] - Somatoria dos pesos das disciplinas                                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEstrutura da array aDisciplina                                           ณ
	//ณฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤณ
	//ณ[1] - Codigo do Curso                                                    ณ
	//ณ[2] - Codigo da Disciplina                                               ณ
	//ณ[3] - Peso da Disciplina                                                 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEstrutura da array aGabarito                                             ณ
	//ณฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤณ
	//ณ[1] - Codigo do Gabarito                                                 ณ
	//ณ[2] - Codigo da Disciplina                                               ณ
	//ณ[3] - Numero de Acertos                                                  ณ
	//ณ[4] - Somat๓ria dos pesos das questoes                                   ณ
	//ณ[5] - Nota da Avaliacao Dissertativa                                     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณInicia o processamento do Gabarito ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery:= "SELECT JA8_CODCUR, JA8_CODDIS, JA8_PESO"
	cQuery+= " FROM " + RetSqlName('JA8') + " JA8"
	cQuery+= " WHERE JA8_FILIAL = '" + xFilial("JA8") + "'"
	cQuery+= "   AND JA8_CODIGO = '" + cCodPro + "'"
	cQuery+= "   AND JA8_FASE   = '" + cCodFas + "'"
	cQuery+= "   AND JA8.D_E_L_E_T_ <> '*' "
	cQuery+= " ORDER BY JA8_CODCUR, JA8_CODDIS"
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)		
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.) 
  	While TCQ->(!Eof())
		nContAux++
		IncProc(OemtoAnsi(STR0004)+' '+TCQ->JA8_CODCUR+ ' ' +TCQ->JA8_CODDIS + ' '+Strzero(nContAux,7) ) // "Processando gabarito"
		aAdd( aDisciplina, { TCQ->JA8_CODCUR, TCQ->JA8_CODDIS, TCQ->JA8_PESO })
		TCQ->(dbSkip())
	Enddo
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)		

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณOrdena as disciplinasณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	Asort(aDisciplina,,, { |x,y| x[1] + x[2] < y[1] + y[2] })
	dbSelectArea('JA1')
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDefine a regua de processamentoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	cQuery := "SELECT COUNT(*) REGUA FROM " 
	cQuery += retsqlname('JA1') + " JA1, " + retsqlname('JAV') + " JAV "
	cQuery += " WHERE   JA1.JA1_FILIAL = '" + xFilial("JA1") + "'"
	cQuery += " 	AND JAV.JAV_FILIAL = '" + xFilial('JAV') + "'"
	cQuery += " 	AND JA1.JA1_PROSEL = '" + cCodPro + "'"	
	If lConIns
	 	cQuery += " AND JA1.JA1_CODINS BETWEEN '" + cInscDe + "' AND '" + cInscAt + "' " 
	endif
	cQuery += " 	AND JAV.JAV_CODCAN = JA1.JA1_CODINS "
	cQuery += " 	AND JAV.JAV_CODPRO = JA1.JA1_PROSEL "
	cQuery += " 	AND JAV.JAV_CODFAS = '" + cCodFas + "'"
	cQuery += " 	AND JAV.D_E_L_E_T_ <> '*'"	
	cQuery += "   	AND JA1.D_E_L_E_T_ <> '*'"	
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)		
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.) 
	ProcRegua(TCQ->REGUA)	
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)			
	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSeleciona os candidatos ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	cQuery := "SELECT DISTINCT JA1.JA1_CODINS, JA1.JA1_PROSEL, JAX.JAX_CODCUR FROM "
	cQuery +=  retsqlname("JA1") + " JA1, " + retsqlname("JAX") + " JAX, " + retsqlname("JAV") + " JAV "
	cQuery += " WHERE JA1.JA1_FILIAL   = '" + xFilial("JA1") + "'"
	cQuery += "		AND	JAX.JAX_FILIAL = '" + xFilial("JAX") + "'"
	cQuery += "		AND	JAV.JAV_FILIAL = '" + xFilial("JAV") + "'"
	cQuery += "		AND	JA1.JA1_PROSEL = '" + cCodPro + "'"
	If lConIns
	 	cQuery += " AND JA1.JA1_CODINS BETWEEN '" + cInscDe + "' AND '" + cInscAt + "' " 
	endif
	cQuery += "	AND	JAX.JAX_CODCAN = JA1.JA1_CODINS "
	cQuery += "	AND	JAV.JAV_CODCAN = JA1.JA1_CODINS "
	cQuery += "	AND	JAV.JAV_CODPRO = JA1.JA1_PROSEL "
	cQuery += "	AND	JAV.JAV_CODFAS = '" + cCodFas + "'"
	cQuery += "	AND	JAV.JAV_CODGAB = '" + aCodGab[nInd] + "'"
	cQuery += " AND JAV.JAV_CODCUR = JAX.JAX_CODCUR "
	cQuery += " AND JAV.JAV_DTFASE = '" + dtos(dData) + "'"
	If lAgenda
		cQuery += " AND JAV.JAV_HIFASE = '" + cHoraI + "'"
		cQuery += " AND JAV.JAV_HFFASE = '" + cHoraF + "'"	
	endif
	cQuery += "	AND	JA1.D_E_L_E_T_ <> '*' "
	cQuery += "	AND	JAX.D_E_L_E_T_ <> '*' "
	cQuery += "	AND	JAV.D_E_L_E_T_ <> '*' "
	cQuery += "	ORDER BY JAX.JAX_CODCUR "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.) 
	    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPara cada candidato verifica a pontuacaoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	While TCQ->(!Eof())
		nContAux++
		IncProc('Processando '+TCQ->JA1_CODINS+' '+TCQ->JA1_PROSEL+' '+TCQ->JAX_CODCUR+ ' ' + Strzero(nContAux,7) ) // "Processando gabarito"
			
		lProcessou := .T.
			
		nPeso := 0
		nPos := aScan( aDisciplina, {|x| x[1] == TCQ->JAX_CODCUR })
		if nPos > 0
			nPos2 := aScan( aPesoTot, {|x| x[1] == TCQ->JAX_CODCUR })
			if nPos2 > 0
				nPeso := aPesoTot[nPos2, 2]
			else
				While len(aDisciplina) >= nPos .and. aDisciplina[nPos, 1] == TCQ->JAX_CODCUR
					nPeso += aDisciplina[nPos, 3]
					nPos++
				Enddo
				aAdd( aPesoTot, { TCQ->JAX_CODCUR, nPeso })
			endif
		endif
			
		nPos := aScan( aCursos, {|x| x[3] + x[1] == TCQ->JA1_CODINS + TCQ->JAX_CODCUR })
		If nPos == 0
			aAdd( aCursos, { JAX_CODCUR, nPeso, TCQ->JA1_CODINS})
		Endif
		
		TCQ->(dbSkip())
	Enddo
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)	
	dbSelectArea('JA1')
		
	Asort(aCursos,,, { |x,y| x[3] + x[1] < y[3] + y[1] })
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPosiciona o arquivo de Candidatos x Respostas ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aGabarito := {}
	ProcRegua(0)
	cQuery := "SELECT DISTINCT JA1.JA1_CODINS, JA1.JA1_PROSEL, JAP.JAP_CODRES, JAP.JAP_CODQUE, JAP.JAP_CODDIS FROM "
	cQuery +=  retsqlname('JA1') + " JA1, " + retsqlname("JAP") + " JAP, " + retsqlname("JAV") + " JAV "
	cQuery += " WHERE    JA1.JA1_FILIAL = '" + xFilial("JA1") + "'"
	cQuery += "   	AND  JAP.JAP_FILIAL = '" + xFilial("JAP") + "'"
	cQuery += "		AND  JAV.JAV_FILIAL = '" + xFilial("JAV") + "'"
	cQuery += "   	AND  JA1.JA1_PROSEL = '" + cCodPro + "'"
	If lConIns
	 	cQuery += " AND JA1_CODINS BETWEEN '" + cInscDe + "' AND '" + cInscAt + "' " 
	endif     
	cQuery += " 	AND JAV.JAV_CODPRO = JA1.JA1_PROSEL "
	cQuery += " 	AND JAV.JAV_CODFAS = '" + cCodFas + "'"
	cQuery += " 	AND JAV.JAV_CODCAN = JA1.JA1_CODINS "	
	cQuery += "	 	AND JAV.JAV_DTFASE  = '" + dtos(dData) + "'"
	If lAgenda
		cQuery += " AND JAV.JAV_HIFASE = '" + cHoraI + "'"
		cQuery += " AND JAV.JAV_HFFASE = '" + cHoraF + "'"	
	endif
	cQuery += "   	AND JAP.JAP_CODCAN  = JA1.JA1_CODINS"
	cQuery += "   	AND JAP.JAP_CODGAB  = '" + aCodGab[nInd] + "'"
	cQuery += "   	AND JAV.D_E_L_E_T_ <> '*' "
	cQuery += "   	AND JAP.D_E_L_E_T_ <> '*' " 
	cQuery += "   	AND JA1.D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY JA1_CODINS "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.) 
	
	If TCQ->(Eof())
		cQuery := "SELECT DISTINCT JAA_CODCAN, JAA_CODIGO, JAA_CODQUE, JAA_CODDIS, JAA_NOTA FROM "
		cQuery += RetSqlname('JA1') + " JA1, " + retsqlname("JAA") + " JAA, " + retsqlname('JAV') + " JAV "
		cQuery += " WHERE   JA1.JA1_FILIAL = '" + xFilial("JA1") + "'"
		cQuery += " 	AND JAA.JAA_FILIAL = '" + xFilial("JAA") + "'"
		cQuery += " 	AND JAV.JAV_FILIAL = '" + xFilial("JAV") + "'"		
		cQuery += " 	AND JA1.JA1_PROSEL = '" + cCodPro + "'"
		If lConIns
		 	cQuery += " 	AND JA1_CODINS BETWEEN '" + cInscDe + "' AND '" + cInscAt + "' " 
		endif
        cQuery += " 	AND JAV.JAV_CODPRO = JA1.JA1_PROSEL " 
        cQuery += " 	AND JAV.JAV_CODFAS = '" +  cCodFas + "'"
        cQuery += " 	AND JAV.JAV_CODCAN = JA1.JA1_CODINS "
		cQuery += "	 	AND JAV.JAV_DTFASE  = '" + dtos(dData) + "'"
		If lAgenda
			cQuery += " AND JAV.JAV_HIFASE = '" + cHoraI + "'"
			cQuery += " AND JAV.JAV_HFFASE = '" + cHoraF + "'"	
		endif			
		cQuery += " 	AND JAA.JAA_FASE = '" + cCodFas + "'"
		cQuery += " 	AND JAA.JAA_CODGAB = '" + aCodGab[nInd] + "'"
		cQuery += " 	AND JAA.JAA_CODCAN = JA1.JA1_CODINS"
		cQuery += " 	AND JAA.D_E_L_E_T_ <> '*'"
		cQuery += " 	AND JA1.D_E_L_E_T_ <> '*'"
		cQuery += " 	AND JAV.D_E_L_E_T_ <> '*'"
		cQuery += " ORDER BY JAA_CODCAN "
		cQuery := ChangeQuery(cQuery)
		iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .F.) 
			
		While QRY->(!Eof())
			aGabarito  := {}
			cCandidato := QRY->JAA_CODCAN
			While QRY->(!Eof()) .And. QRY->JAA_CODCAN == cCandidato
				IncProc(OemtoAnsi(STR0017) + ' ' + QRY->JAA_CODCAN) // "Calculando pontuacao..."
	
				if ( nQue := aScan( aJAM, { |x| x[1] == xFilial("JAM")+aCodGab[nInd]+QRY->JAA_CODDIS+QRY->JAA_CODQUE } ) ) > 0
					if ( nPos := aScan( aGabarito, {|x| x[1]+x[2] == aCodGab[nInd]+QRY->JAA_CODDIS }) ) == 0
						aAdd( aGabarito, { aCodGab[nInd], QRY->JAA_CODDIS, 0, aJAM[nQue,2], ( QRY->JAA_NOTA * aJAM[nQue,2] * 100) } )
					else
						aGabarito[nPos][5] += ( QRY->JAA_NOTA * aJAM[nQue,2] * 100)
						aGabarito[nPos][4] += aJAM[nQue,2]
					endif
				else
					AcaLog( cArquivo, STR0007 + QRY->JAA_CODQUE + STR0008 )	//"Nใo encontrou a pergunta "###"no cadastro de quest๕es."
					lLog150 := .T.
				endif
				QRY->( dbSkip() )
			EndDo

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCalcula a pontuacao final do candidato.       ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea('JA1')
			If JA1->( FieldPos( "JA1_CVEST" ) ) > 0
				If Posicione("JA1",1,xFilial("JA1")+cCandidato,"JA1_CVEST") == "1"
					Aca150Calc(cCandidato,aCursos,aGabarito,aDisciplina,cCodPro,cCodFas)
				Endif
			Else
				Aca150Calc(cCandidato,aCursos,aGabarito,aDisciplina,cCodPro,cCodFas)
			Endif
        	
			if lac150MED 
  			     aAreaPe := getArea()
  			     ExecBlock("AC150MED", .F., .F.,{cCandidato,aCursos,aGabarito,aDisciplina,cCodPro,cCodFas})
  			     RestArea(aAreaPe)
  			endif
	  		dbSelectArea('QRY')
		EndDo
		iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	Else
		While TCQ->(!Eof())
			aGabarito  := {}
			cCandidato := TCQ->JA1_CODINS
			
			While TCQ->(!Eof()) .And. TCQ->JA1_CODINS == cCandidato
				IncProc(OemtoAnsi(STR0017) + ' ' + TCQ->JA1_CODINS) // "Calculando pontuacao..."
			
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณVerifica o peso das questoes ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If (nQue:= aScan( aJAM, {|x| x[1] == xFilial("JAM")+aCodGab[nInd]+TCQ->JAP_CODDIS + TCQ->JAP_CODQUE})) > 0
				
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณVerifica o percentual de acerto na resposta ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If JAM->( FieldPos( "JAM_ANULA" ) ) > 0 .And. aJAM[nQue][3] == "1" //questao anulada
						nAcerto := 100
					ElseIf !Empty(TCQ->JAP_CODRES) .And. ;
						(nQueRes:= aScan( aJAN, {|x| x[1] == xFilial("JAN") + aCodGab[nInd]+TCQ->JAP_CODQUE+TCQ->JAP_CODRES})) > 0
						nAcerto := (aJAN[nQueRes][2] * aJAM[nQue][2])
					ElseIf Empty(TCQ->JAP_CODRES)
						nAcerto := 0
					Else
						AcaLog( cArquivo, STR0009 + JAP_CODRES + STR0010 + TCQ->JAP_CODQUE) // "Nใo encontrou a resposta " | "para a questใo "
						lLog150 := .T.
						nAcerto := 0
					Endif
						
					nPos := aScan( aGabarito, {|x| x[1]+x[2] == aCodGab[nInd]+TCQ->JAP_CODDIS })
					If nPos == 0
						aAdd( aGabarito, { aCodGab[nInd], TCQ->JAP_CODDIS, nAcerto, aJAM[nQue][2], 0 } )
					Else
						aGabarito[nPos][3] += nAcerto
						aGabarito[nPos][4] += aJAM[nQue][2]
					Endif
						
				Else
					AcaLog( cArquivo, STR0007 + JAP_CODQUE + STR0008 )	//"Nใo encontrou a pergunta " | "no cadastro de quest๕es."
					lLog150 := .T.
				Endif
					
				dbSelectArea('TCQ')
				TCQ->(dbSkip())
			EndDo
	
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica a nota da avaliacao dissertativa ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			JAA->( dbSetOrder(1) )	//JAA_FILIAL+JAA_CODIGO+JAA_FASE+JAA_CODCAN+JAA_CODDIS+JAA_CODQUE
			JAA->( dbSeek( xFilial("JAA")+PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) + PADR(cCodFas, TamSx3("JA8_FASE")[1])+cCandidato ) )
					
			while JAA->( !eof() ) .and. JAA->( JAA_FILIAL+JAA_CODIGO+JAA_FASE+JAA_CODCAN ) == xFilial("JAA")+cCodPro+cCodFas+cCandidato
				if ( nQue := aScan( aJAM, { |x| x[1] == xFilial("JAM")+aCodGab[nInd]+JAA->JAA_CODDIS+JAA->JAA_CODQUE } ) ) > 0
					if ( nPos := aScan( aGabarito, {|x| x[1]+x[2] == aCodGab[nInd]+JAA->JAA_CODDIS }) ) == 0
						aAdd( aGabarito, { aCodGab[nInd], JAA->JAA_CODDIS, 0, aJAM[nQue,2], ( JAA->JAA_NOTA * aJAM[nQue,2] * 100) } )
					else
						aGabarito[nPos][5] += ( JAA->JAA_NOTA * aJAM[nQue,2] * 100)
						aGabarito[nPos][4] += aJAM[nQue,2]
					endif
				else
					AcaLog( cArquivo, STR0007 + JAA->JAA_CODQUE + STR0008 )	//"Nใo encontrou a pergunta "###"no cadastro de quest๕es."
					lLog150 := .T.
				endif
					
				JAA->( dbSkip() )
			EndDO
	
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCalcula a pontuacao final do candidato.       ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea('JA1')
			If JA1->( FieldPos( "JA1_CVEST" ) ) > 0
				If Posicione("JA1",1,xFilial("JA1")+cCandidato,"JA1_CVEST") == "1"
					Aca150Calc(cCandidato,aCursos,aGabarito,aDisciplina,cCodPro,cCodFas)
				Endif
			Else
				Aca150Calc(cCandidato,aCursos,aGabarito,aDisciplina,cCodPro,cCodFas)
			Endif
	
			if lac150MED 
		    	 aAreaPe := getArea()
		    	 ExecBlock("AC150MED", .F., .F.,{cCandidato,aCursos,aGabarito,aDisciplina,cCodPro,cCodFas})
		    	 RestArea(aAreaPe)
			endif
			dbSelectArea('TCQ')
		Enddo
	EndIf
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	
	If lExistJDP .OR. lExistJH9
		cQuery := "SELECT DISTINCT JAV.JAV_CODINS CODINS, JA1.JA1_CHIST CHIST "
		cQuery += iif(lCenem,", JA1.JA1_CENEM ","")
		cQuery += "FROM " + RetSqlName("JA1") + " JA1, " + retsqlname('JAV') + " JAV "
		cQuery += "WHERE JA1.JA1_FILIAL = '" + xFilial("JA1") + "' "
		cQuery += " 	AND JAV.JAV_FILIAL = '" + xFilial("JAV") + "'"
		cQuery += " 	AND JA1.JA1_PROSEL = '" + cCodPro + "'"
		If lConIns
		 	cQuery += " 	AND JA1_CODINS BETWEEN '" + cInscDe + "' AND '" + cInscAt + "' " 
		endif
		cQuery += " 	AND JAV.JAV_CODPRO = JA1.JA1_PROSEL "
		cQuery += "		AND JAV.JAV_CODFAS = '" + cCodFas + "'" 
		cQuery += " 	AND JAV.JAV_CODCAN = JA1.JA1_CODINS "
		cQuery += " 	AND JAV.JAV_DTFASE = '" + dtos(dData) + "'"
		if lAgenda
		  	cQuery += " AND JAV.JAV_HIFASE = '" + cHoraI + "'"
		  	cQuery += " AND JAV.JAV_HFFASE = '" + cHoraF + "'"
		endif
		cQuery += "     AND JAV.D_E_L_E_T_ = ' ' "
		cQuery += "  	AND JA1.D_E_L_E_T_ = ' ' "
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.) 
					
		While !TCQ->(eof())
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCalcula a pontuacao no ENEN do candidato.     ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If lExistJDP .And. lCenem
				If TCQ->JA1_CENEM == "1"
					Aca150ENEM(cProcSel, cCodFas, TCQ->JA1_CODINS, aCodGab[nInd])
				Endif
			EndIf
	
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCalcula a pontuacao no Historico Escolar do candidato.     ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If lExistJH9
				If TCQ->JA1_CHIST == "1"
					Aca150HIST(cProcSel, cCodFas, TCQ->JA1_CODINS, aCodGab[nInd])
				Endif
			EndIf
			TCQ->(dbSkip())
			IncProc(OemtoAnsi(STR0004) + ' ' + TCQ->JA1_CODINS ) // "Processando gabarito"					
		EndDo
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	Endif
	
Next nInd
					

	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCaso o gabarito seja processado com sucesso atualiza status de processamentoณ
	//ณdo Processo Seletivo X Fase                                                 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := "SELECT JAI.R_E_C_N_O_ REC FROM " + retsqlname('JAI') + " JAI "
	cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "'"
	cQuery += " 	AND JAI.JAI_CODIGO = '" + cCodPro + "'"
	cQuery += " 	AND JAI.JAI_FASE = '" + cCodFas + "'"
	cQuery += " 	AND JAI.JAI_DTNOR = '" + dtos(dData) + "'"
	If lAgenda
		cQuery += " AND JAI.JAI_HRNDE = '" + cHoraI + "'"
		cQuery += " AND JAI.JAI_HRNATE = '" + cHoraF + "'"
	endif
	cQuery += " 	AND JAI.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery) 
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.) 
	dbSelectArea("JAI") 	// Processo Seletivo X Fase            
	While TCQ->(!Eof())
	   	JAI->(dbGoTo(TCQ->REC))
	   	RecLock('JAI',.F.)
	   	JAI->JAI_STATUS := '1'
	   	JAI->(msUnlock())
	   	TCQ->(dbSkip())
	EndDo
   	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza Status JA6 												  ณ
//|Se todas as fases ja foram processadas, marca como 1=ja processado.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JAI') + " JAI "
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "'"
cQuery += " 	AND JAI.JAI_CODIGO = '" + cCodPro + "'"
cQuery += " 	AND JAI.JAI_STATUS = ' ' "
cQuery += " 	AND JAI.D_E_L_E_T_ <> '*' " 
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.) 
lFechaPs := iif(TCQ->TOTAL > 0,.F.,.T.)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	
dbSelectArea("JA6")	
JA6->(dbSetOrder(1))
If JA6->(dbSeek(xFilial("JA6")+ PADR(cCodPro,TamSX3("JA8_CODIGO")[1])) )
	RecLock("JA6",.F.)
	JA6->JA6_STATUS := Iif(lFechaPS,"1","2") // Status: 1=ja processado, 2=Fase Processada
	JAI->(MsUnLock())
EndIf     


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe mensagem de alerta ao usuario sobre fimณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                     
If lLog150
	If MsgYesNo(STR0049+" "+STR0048)  
		OurSpool(cNomeArq)
	Endif
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca150CalcบAutor  ณMarcos Cesar        บ Data ณ  18/03/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula a pontuacao final do candidato.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณAca150Calc(ExpC1,ExpA1,ExpA2,ExpA3,ExpC2,ExpC3)             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Codigo do Candidato.                                บฑฑ
ฑฑบ          ณExpA1 - Array dos cursos de cada candidato                  บฑฑ
ฑฑบ          ณExpA2 - Array com o gabarito de cada candidato              บฑฑ
ฑฑบ          ณExpA3 - Array com as informacoes das disciplinas            บฑฑ
ฑฑบ          ณExpC2 - Codigo do Processo Seletivo                         บฑฑ
ฑฑบ          ณExpC3 - Fase do Processo Seletivo                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa150                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Aca150Calc(cCandidato,aCursos,aGabarito,aDisciplina)
Local nElem      := Ascan(aCursos, { |x| x[3] == cCandidato })
Local nNotaCurso := 0
Local nY         := 0
				
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFaz o calculo das notas por disciplinaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While !Empty(nElem) .And. nElem <= Len(aCursos) .And. aCursos[nElem][3] == cCandidato
	nNotaCurso := 0
					
	For nY := 1 to Len(aGabarito)
		nTotal := aGabarito[nY][3] + aGabarito[nY][5]
		// Pega o peso da disciplina
		nPos := aScan(aDisciplina, {|x| x[1]+x[2]==aCursos[nElem][1]+aGabarito[nY][2] })
		If nPos > 0
			nPesoDis := aDisciplina[nPos][3]
		Else
			nPesoDis := 1
		Endif
		nNotaDis := (nTotal * nPesoDis)/100
		nNotaCurso += nNotaDis
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava as notas por disciplina no JB4 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dbSelectArea("JB4")
		dbSetOrder(1)
		If dbSeek(xFilial("JB4")+ PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) + PADR(cCodFas, TamSx3("JA8_FASE")[1]) + cCandidato+aCursos[nElem][1]+aGabarito[nY][2])
			RecLock("JB4",.F.)
		Else
			RecLock("JB4",.T.)
			JB4->JB4_FILIAL	:= xFilial("JB4")
			JB4->JB4_PROCES	:= cCodPro
			JB4->JB4_FASE	:= cCodFas
			JB4->JB4_CODCAN	:= cCandidato
			JB4->JB4_CODDIS	:= aGabarito[nY][2]
			JB4->JB4_CODCUR	:= aCursos[nElem][1]
		Endif
		JB4->JB4_PONTUA := Round(nNotaDis,TamSX3("JB4_PONTUA")[2])

		JB4->(MsUnlock())
	Next nY
					
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava as notas por curso e Faseณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//					nNotaCurso := nNotaCurso / aCursos[nElem][2]
	dbSelectArea("JAV")
	dbSetOrder(1)
	dbSeek(xFilial("JAV")+cCandidato + PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) + PADR(cCodFas, TamSx3("JA8_FASE")[1]) + aCursos[nElem][1]+"1")

	RecLock("JAV",.F.)
	JAV->JAV_PONTUA	:= Round(nNotaCurso,TamSX3("JAV_PONTUA")[2]) 
	JAV->(MsUnlock())
					
	nElem := nElem + 1
EndDo

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca150ENEMบAutor  ณAlessandro Eric     บ Data ณ  21/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula a pontuacao do candidato no ENEM.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณAca150ENEM(cCodIns, cCodGab)              				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcCodIns:   codigo do candidato                              บฑฑ
ฑฑบ          ณcCodGab:   codigo do gabarito                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAca150                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Aca150ENEM(cCodIns, cCodGab)
Local nNota  := 0
Local pCon   := 0
Local aArea  := GetArea()
Local aNotas := {}
Local nDiscrel := 0
Local i := 0
Local nQuest := 0

cQuery := "SELECT JDP_TIPO, JDP_NOTA, JDP_DISCIP, JDP_CONCEI "
cQuery += " FROM " + RetSqlName("JDP") + " JDP "
cQuery += " WHERE JDP.JDP_FILIAL = '"  + xFilial("JDP") + "' "
cQuery += " AND   JDP.D_E_L_E_T_ = ' ' "
cQuery += " AND   JDP.JDP_CODINS = '"  + cCodIns        + "' "
cQuery := ChangeQuery(cQuery)

dbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), 'TRBENEM' )

TRBENEM->(dbGoTop())

If !TRBENEM->(Eof())
	JAV->(dbSetOrder(3)) //JAV_FILIAL+JAV_CODCAN+JAV_CODPRO+JAV_CODFAS+JAV_FORMA
	JDM->(dbSetOrder(1)) //JDM_FILIAL+JDM_PROSEL+JDM_FORMA+JDM_DISCIP
	JDR->(dbSetOrder(2)) //JDR_FILIAL+JDR_CODIGO+JDR_CONCEI
	         
	While !TRBENEM->(EOF())
	    JDM->(dbSeek(xFilial("JDM")+ PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) +"1"+TRBENEM->JDP_DISCIP))
		If TRBENEM->JDP_TIPO == '1'
            nNota := 0

			cQuery := "SELECT COUNT(JAM.JAM_CODQUE) nQuest"
			cQuery += " FROM "                    + RetSqlName("JAM")  + " JAM "
			cQuery += " WHERE JAM.JAM_CODGAB = '" + cCodGab            + "' "
			cQuery += "   AND JAM.JAM_FILIAL = '" + xFilial("JAM")     + "' "
			cQuery += "   AND JAM.D_E_L_E_T_ = ''"
			cQuery += "   AND JAM.JAM_TIPO   = '2'" //OBJETIVA
			cQuery += " GROUP BY JAM.JAM_CODGAB"
			cQuery := ChangeQuery(cQuery)

			dbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), 'TRBNQuest' )
			nQuest := TRBNQuest->nQuest
			TRBNQuest->(dbCloseArea())

			If JDM->JDM_CRIAVA == "1"//Nota
				nNota := TRBENEM->JDP_NOTA * (nQuest/100)
			Endif

			aadd(aNotas, {TRBENEM->JDP_DISCIP, nNota, .F.})

		ElseIf TRBENEM->JDP_TIPO == '2'//disciplina
            nNota := 0
			pCon := 0
			
			If !Empty(TRBENEM->JDP_DISCIP)
				If !Empty(TRBENEM->JDP_DISCIP)
					cQuery := "SELECT COUNT(JAM.JAM_CODQUE) nQuest"
					cQuery += " FROM "                    + RetSqlName("JAM")  + " JAM "
					cQuery += " WHERE JAM.JAM_CODGAB = '" + cCodGab             + "' "
					cQuery += "   AND JAM.JAM_CODDIS = '" + TRBENEM->JDP_DISCIP + "' "
					cQuery += "   AND JAM.JAM_FILIAL = '" + xFilial("JAM")     + "' "
					cQuery += "   AND JAM.D_E_L_E_T_ = ''"
					cQuery += "   AND JAM.JAM_TIPO   = '2'" //OBJETIVA
					cQuery += " GROUP BY JAM.JAM_CODGAB"
					cQuery := ChangeQuery(cQuery)
		
					dbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), 'TRBNQuest' )
					nQuest := TRBNQuest->nQuest
					TRBNQuest->(dbCloseArea())
		
				Endif
			Endif

			If !Empty(JDM->JDM_EQVCON)
				If Empty(TRBENEM->JDP_CONCEI)
					If JDR->(MsSeek(xFilial("JDR")+JDM->JDM_EQVCON))
						While pCon == 0 .AND. JDR->(!EOF()) .AND. JDR->(JDR_FILIAL+JDR_CODIGO) == xFilial("JDR")+JDM->JDM_EQVCON
							If TRBENEM->JDP_NOTA >= JDR->JDR_NOTINI .AND. TRBENEM->JDP_NOTA <= JDR->JDR_NOTFIM
								pCon := JDR->JDR_PERC
							Endif
							JDR->(dbSkip())
						End
					Endif
				Else
					If JDR->(MsSeek(xFilial("JDR")+JDM->JDM_EQVCON+TRBENEM->JDP_CONCEI))
						pCon := JDR->JDR_PERC
					Endif
				Endif
			Endif
			
			If !Empty (JDM->JDM_DISREL)
				nPos := aScan( aNotas, {|x| x[1] == JDM->JDM_DISREL })
				If nPos <> 0
					nDiscrel := aNotas[nPos][2]
					aNotas[nPos][3] := .T.
				Endif
            Endif
			
			If pCon <> 0 .AND. nDiscRel <> 0
				nNota := nDiscRel * (pCon/100)
			ElseIf pCon <> 0
				nNota := nQuest * (pCon/100)
			Else
				nNota := TRBENEM->JDP_NOTA * (nQuest/100)
			Endif
			
			aadd(aNotas, {TRBENEM->JDP_DISCIP, nNota, .F.})
		Endif
		TRBENEM->(dbSkip())
	End
Endif

nNota := 0

For i = 1 to len(aNotas)
	If !aNotas[i][3]
		nNota += aNotas[i][2]
	Endif
Next i

If JAV->(MsSeek(xFilial("JAV")+cCodIns+ PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) + PADR(cCodFas, TamSx3("JA8_FASE")[1]) +"2"))
	While JAV->(!EOF()) .AND. JAV->(JAV_FILIAL+JAV_CODCAN+JAV_CODPRO+JAV_CODFAS+JAV_FORMA) == xFilial("JAV")+cCodIns+cCodPro+cCodFas+"2"
		Reclock("JAV",.F.)
		JAV->JAV_PONTUA = Round(nNota,0)
		MsUnlock()
		JAV->(dbSkip())
	End
Endif

TRBENEM->(dbCloseArea())
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca150HISTบAutor  ณAlessandro Eric     บ Data ณ  21/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula a pontuacao do candidato no Historico Escolar.      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณAca150HIST(cCodIns, cCodGab)    					          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcCodIns:   codigo do candidato                              บฑฑ
ฑฑบ          ณcCodGab:   codigo do gabarito                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAca150                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Aca150HIST(cCodIns, cCodGab)
Local nNota  := 0
Local nMedia := 0
Local pCon   := 0
Local aArea  := GetArea()
Local aNotas := {}
Local nDiscrel := 0
Local nQuest := 0
Local i := 0
Local cChave := ""
Local nConce := 0

JA6->(dbSetOrder(1))//JA6_FILIAL+JA6_CODIGO
JA6->(MsSeek(xFilial("JA6")+cCodPro))

cQuery := "SELECT * "
cQuery += " FROM " + RetSqlName("JH9") + " JH9 "
cQuery += " WHERE JH9.JH9_FILIAL = '"  + xFilial("JH9") + "' "
cQuery += " AND   JH9.D_E_L_E_T_ = ' ' "
cQuery += " AND   JH9.JH9_CODINS = '"  + cCodIns        + "' "
cQuery := ChangeQuery(cQuery)

dbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), 'TRBHIST' )

If !TRBHIST->(Eof())
	JAV->(dbSetOrder(3))//JAV_FILIAL+JAV_CODCAN+JAV_CODPRO+JAV_CODFAS+JAV_FORMA
	JDM->(dbSetOrder(1))//JDM_FILIAL+JDM_PROSEL+JDM_FORMA+JDM_DISCIP
	JDR->(dbSetOrder(2))//JDR_FILIAL+JDR_CODIGO+JDR_CONCEI

	While !TRBHIST->(EOF())
	    JDM->(dbSeek(xFilial("JDM")+PADR(cCodPro,TamSX3("JA8_CODIGO")[1])+"2"+TRBHIST->JH9_DISCIP))
		nNota := 0	
		If TRBHIST->JH9_TIPO == '1'
			
			If JDM->JDM_CRIAVA == "1"//Nota
	            nMedia := TRBHIST->JH9_NOTA1 + TRBHIST->JH9_NOTA2 + TRBHIST->JH9_NOTA3
	            n := 0
				If TRBHIST->JH9_NOTA1 <> 0
					n += 1
				Endif
				If TRBHIST->JH9_NOTA2 <> 0
					n += 1
				Endif
				If TRBHIST->JH9_NOTA3 <> 0
					n += 1
				Endif
	
	            If n <> 0 
	            	nMedia := nMedia / n
				Else
					nMedia := 0
				Endif
	            
			ElseIf JDM->JDM_CRIAVA == "2"//Conceito
				pCon := 0
				If !Empty(JDM->JDM_EQVCON) //Possui equivalencia de conceitos
					cChave := xFilial("JDR")+JDM->JDM_EQVCON+TRBHIST->JH9_CONCE1

					If JDR->(dbSeek(cChave))
						pCon := pCon + JDR->JDR_PERC
						nConce += 1
					Endif

					cChave := xFilial("JDR")+JDM->JDM_EQVCON+TRBHIST->JH9_CONCE2
					If JDR->(dbSeek(cChave))
						pCon := pCon + JDR->JDR_PERC
						nConce += 1
					Endif

					cChave := xFilial("JDR")+JDM->JDM_EQVCON+TRBHIST->JH9_CONCE3
					If JDR->(dbSeek(cChave))
						pCon := pCon + JDR->JDR_PERC
						nConce += 1
					Endif
					nMedia := pCon / nConce
				Endif
			
			ElseIf JDM->JDM_CRIAVA == "3"//Ambos
	            nMedia := TRBHIST->JH9_NOTA1 + TRBHIST->JH9_NOTA2 + TRBHIST->JH9_NOTA3
	            n := 0
				If TRBHIST->JH9_NOTA1 <> 0
					n += 1
				Endif
				If TRBHIST->JH9_NOTA2 <> 0
					n += 1
				Endif
				If TRBHIST->JH9_NOTA3 <> 0
					n += 1
				Endif
	
	            If n <> 0 
	            	nMedia := nMedia / n
				Else
					nMedia := 0
				Endif

				If !Empty(JDM->JDM_EQVCON) //Possui equivalencia de conceitos
					cChave := xFilial("JDR")+JDM->JDM_EQVCON+TRBHIST->JH9_CONCE1
					If JDR->(dbSeek(cChave))
						pCon := pCon + JDR->JDR_PERC
						nConce += 1
					Endif

					cChave := xFilial("JDR")+JDM->JDM_EQVCON+TRBHIST->JH9_CONCE2
					If JDR->(dbSeek(cChave))
						pCon := pCon + JDR->JDR_PERC
						nConce += 1
					Endif

					cChave := xFilial("JDR")+JDM->JDM_EQVCON+TRBHIST->JH9_CONCE3
					If JDR->(dbSeek(cChave))
						pCon := pCon + JDR->JDR_PERC
						nConce += 1
					Endif
					nMedia := nMedia + pCon / nConce
				Endif

			Endif

			If JA6->JA6_HISGAB == "2"
				nNota := nMedia
			Else
				cQuery := "SELECT COUNT(JAM.JAM_CODQUE) nQuest"
				cQuery += " FROM "                    + RetSqlName("JAM")  + " JAM "
				cQuery += " WHERE JAM.JAM_CODGAB = '" + cCodGab             + "' "
				cQuery += "   AND JAM.JAM_FILIAL = '" + xFilial("JAM")     + "' "
				cQuery += "   AND JAM.D_E_L_E_T_ = ''"
				cQuery += "   AND JAM.JAM_TIPO   = '2'" //OBJETIVA
				cQuery += " GROUP BY JAM.JAM_CODGAB"
				cQuery := ChangeQuery(cQuery)
	
				dbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), 'TRBNQuest' )
				nQuest := TRBNQuest->nQuest
				TRBNQuest->(dbCloseArea())
				nNota := nMedia * (nQuest/100)
			Endif
			aadd(aNotas, {TRBHIST->JH9_DISCIP, nNota, .F.})
	
		ElseIf TRBHIST->JH9_TIPO == '2'
            
			If JDM->JDM_CRIAVA == "1"//Nota
	            nMedia := TRBHIST->JH9_NOTA1 + TRBHIST->JH9_NOTA2 + TRBHIST->JH9_NOTA3
	            n := 0
				If TRBHIST->JH9_NOTA1 <> 0
					n += 1
				Endif
				If TRBHIST->JH9_NOTA2 <> 0
					n += 1
				Endif
				If TRBHIST->JH9_NOTA3 <> 0
					n += 1
				Endif

	            If n <> 0 
	            	nMedia := nMedia / n
				Else
					nMedia := 0
				Endif
	            
			ElseIf JDM->JDM_CRIAVA == "2"//Conceito
				pCon := 0
				If !Empty(JDM->JDM_EQVCON)
					cChave := xFilial("JDR")+JDM->JDM_EQVCON+TRBHIST->JH9_CONCE1
					If JDR->(dbSeek(cChave))
						pCon := pCon + JDR->JDR_PERC
						nConce += 1
					Endif

					cChave := xFilial("JDR")+JDM->JDM_EQVCON+TRBHIST->JH9_CONCE2
					If JDR->(dbSeek(cChave))
						pCon := pCon + JDR->JDR_PERC
						nConce += 1
					Endif

					cChave := xFilial("JDR")+JDM->JDM_EQVCON+TRBHIST->JH9_CONCE3
					If JDR->(dbSeek(cChave))
						pCon := pCon + JDR->JDR_PERC
						nConce += 1
					Endif
				Endif
			
			ElseIf JDM->JDM_CRIAVA == "3"//Ambos
	            nMedia := TRBHIST->JH9_NOTA1 + TRBHIST->JH9_NOTA2 + TRBHIST->JH9_NOTA3
	            n := 0
				If TRBHIST->JH9_NOTA1 <> 0
					n += 1
				Endif
				If TRBHIST->JH9_NOTA2 <> 0
					n += 1
				Endif
				If TRBHIST->JH9_NOTA3 <> 0
					n += 1
				Endif
	
	            If n <> 0 
	            	nMedia := nMedia / n
				Else
					nMedia := 0
				Endif

				pCon := 0
				nConce := 0
				If !Empty(JDM->JDM_EQVCON)
					cChave := xFilial("JDR")+JDM->JDM_EQVCON+TRBHIST->JH9_CONCE1
					If !Empty(TRBHIST->JH9_CONCE1) .AND. JDR->(dbSeek(cChave))
						pCon := pCon + JDR->JDR_PERC
						nConce += 1
					Endif

					cChave := xFilial("JDR")+JDM->JDM_EQVCON+TRBHIST->JH9_CONCE2
					If !Empty(TRBHIST->JH9_CONCE2) .AND. JDR->(dbSeek(cChave))
						pCon := pCon + JDR->JDR_PERC
						nConce += 1
					Endif

					cChave := xFilial("JDR")+JDM->JDM_EQVCON+TRBHIST->JH9_CONCE3
					If !Empty(TRBHIST->JH9_CONCE3) .AND. JDR->(dbSeek(cChave))
						pCon := pCon + JDR->JDR_PERC
						nConce += 1
					Endif
				Endif

	            If nConce <> 0 
	            	pCon := pCon / nConce
				Else
					pCon := 0
				Endif

			Endif

			If JA6->JA6_HISGAB == "2"
				nNota := nMedia + pCon
			Else
				nQuest := 0
				nNota := 0	

				If !Empty (JDM->JDM_DISREL)
					nPos := aScan( aNotas, {|x| x[1] == JDM->JDM_DISREL })
					If nPos <> 0
						nDiscrel := aNotas[nPos][2]
						aNotas[nPos][3] := .T.
					Endif
	            Endif

				If !empty(TRBHIST->JH9_DISCIP)
					cQuery := "SELECT COUNT(JAM.JAM_CODQUE) nQuest"
					cQuery += " FROM "                    + RetSqlName("JAM")   + " JAM "
					cQuery += " WHERE JAM.JAM_CODGAB = '" + cCodGab             + "' "
					cQuery += "   AND JAM.JAM_CODDIS = '" + TRBHIST->JH9_DISCIP + "' "
					cQuery += "   AND JAM.JAM_FILIAL = '" + xFilial("JAM")      + "' "
					cQuery += "   AND JAM.D_E_L_E_T_ = ''"
					cQuery += "   AND JAM.JAM_TIPO   = '2'" //OBJETIVA
					cQuery += " GROUP BY JAM.JAM_CODGAB"
					cQuery := ChangeQuery(cQuery)

					dbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), 'TRBNQuest' )
					nQuest := TRBNQuest->nQuest
					TRBNQuest->(dbCloseArea())
				Endif

				If pCon <> 0 .AND. nDiscrel == 0
					nNota := nMedia * (nQuest/100)
				ElseIf pCon == 0 .AND. nDiscrel <> 0
					nNota := nMedia * (nDiscrel/100)
				ElseIf pCon == 0 .AND. nDiscrel == 0
					nNota := nMedia * (nQuest/100)
				Else
					nNota := nDiscrel *(pCon / 100)
				Endif

			Endif
			aadd(aNotas, {TRBHIST->JH9_DISCIP, nNota, .F.})        
		
		Endif
		TRBHIST->(dbSkip())
	End
Endif

nNota := 0

For i = 1 to len(aNotas)
	If !aNotas[i][3] 
		nNota += aNotas[i][2]
	Endif
Next i

If Posicione("JA6",1,xFilial("JA6")+cCodPro,"JA6_TIPO")  == "006"
	nNota := nNota / Len(aNotas)
Endif

If JAV->(MsSeek(xFilial("JAV")+cCodIns+ PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) + PADR(cCodFas, TamSx3("JA8_FASE")[1]) +"3"))
	While JAV->(!EOF()) .AND. JAV->(JAV_FILIAL+JAV_CODCAN+JAV_CODPRO+JAV_CODFAS+JAV_FORMA) == xFilial("JAV")+cCodIns+cCodPro+cCodFas+"3"
		Reclock("JAV",.F.)
		JAV->JAV_PONTUA = Round(nNota,0)
		MsUnlock()
		JAV->(dbSkip())
	End
Endif

TRBHIST->(dbCloseArea())
RestArea(aArea)
Return        

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSx  บAutor  ณCesar A. Bianchi    บ Data ณ  17/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjuste do dicionario de dados.                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AjustaSx()
Local aGravaSx := {}
Local aEstrut  := {}
Local i,j
Local aArea := getArea()                          

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria a nova consulta padrao J02Bณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SXB")
SXB->( dbSetOrder(1))
if SXB->( !dbSeek("J02B") )
	aEstrut  := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
   	aGravaSx := {}
 	aADD(aGravaSX,{"J02B","1","01","DB","Fase do PS"           ,"Fase do PS"           ,"Fase do PS"           ,"JAI"                        ,""})
	aADD(aGravaSX,{"J02B","2","01","01","Codigo P.s. + Codigo" ,"Codigo P.s. + Codigo" ,"S.a.t. Code + Stage"  ,""                           ,""})
    aADD(aGravaSX,{"J02B","4","01","01","Codigo Fase"          ,"Codigo Etapa"         ,"Stage Code"           ,"JAI_FASE"                   ,""})
    aADD(aGravaSX,{"J02B","4","01","02","Codigo P.S."          ,"Codigo P.S."          ,"S.A.T. Code"          ,"JAI_CODIGO"                 ,""})   
    aADD(aGravaSX,{"J02B","5","01",""  ,""                     ,""                     ,""                     ,"JAI->JAI_FASE"              ,""})
    aADD(aGravaSX,{"J02B","6","01",""  ,""                     ,""                     ,""                     ,"alltrim(JAI->JAI_CODIGO) == alltrim(cCodPro)" ,""})
    
    For i:=1 to Len(aGravaSx)
		RecLock('SXB',.T.)
		For j:=1 To Len(aGravaSx[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aGravaSx[i,j])
			EndIf
		Next j
		SXB->(MsUnLock())
	Next i
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria a nova consulta padrao J02Cณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SXB")
SXB->( dbSetOrder(1))
if SXB->( !dbSeek("J02C") )
	aEstrut  := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
	aGravaSx := {}
	aADD(aGravaSX,{"J02C","1","01","DB","Data da Fase"         ,"Data da Fase"          ,"Data da Fase"        ,"JAI"                                                                          ,""})
	aADD(aGravaSX,{"J02C","2","01","01","Codigo P.s. + Codigo" ,"Codigo P.s. + Codigo"  ,"S.a.t. Code + Stage" ,""                                                                             ,""})
	aADD(aGravaSX,{"J02C","4","01","01","Codigo P.S."          ,"Codigo P.S."           ,"S.A.T. Code"         ,"JAI_CODIGO"                                                                   ,""})
	aADD(aGravaSX,{"J02C","4","01","02","Codigo Fase"          ,"Codigo Etapa"          ,"Stage Code"          ,"JAI_FASE"                                                                     ,""})
	aADD(aGravaSX,{"J02C","4","01","03","Data Prova"           ,"Fecha Prueba"          ,"Test Date"           ,"JAI_DTNOR"                                                                    ,""})
	aADD(aGravaSX,{"J02C","5","01",""  ,""                     ,""                      ,""                    ,"JAI->JAI_DTNOR"                                                               ,""})
	aADD(aGravaSX,{"J02C","6","01",""  ,""                     ,""                      ,""                    ,"alltrim(JAI->JAI_CODIGO) == alltrim(cCodPro) .and. alltrim(JAI->JAI_FASE) == cCodFas"  ,""})

    For i:=1 to Len(aGravaSx)
		RecLock('SXB',.T.)
		For j:=1 To Len(aGravaSx[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aGravaSx[i,j])
			EndIf
		Next j
		SXB->(MsUnLock())
	Next i
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria a nova consulta padrao J02Dณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SXB")
SXB->( dbSetOrder(1))
if SXB->( !dbSeek("J02D") ) .and. lAgenda
	aEstrut  := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
	aGravaSx := {}
	aADD(aGravaSX,{"J02D","1","01","DB","Hora Inicio Fase/PS","Hora Inicio Fase/PS ","Hora Inicio Fase/PS ","JAI",""})
	aADD(aGravaSX,{"J02D","2","01","01","Codigo P.s. + Codigo","Codigo P.s. + Codigo","S.a.t. Code + Stage",""})      
	aADD(aGravaSX,{"J02D","4","01","01","Codigo P.S.","Codigo P.S.","S.A.T. Code","JAI_CODIGO",""})                   
	aADD(aGravaSX,{"J02D","4","01","02","Codigo Fase","Codigo Etapa","Stage Code","JAI_FASE",""})
	aADD(aGravaSX,{"J02D","4","01","03","Data Prova","Fecha Prueba","Test Date","JAI_DTNOR",""})  
	aADD(aGravaSX,{"J02D","4","01","04","Hora De","De Hora","From Time","JAI_HRNDE",""})  
	aADD(aGravaSX,{"J02D","5","01","","","","","JAI->JAI_HRNDE",""})
	aADD(aGravaSX,{"J02D","6","01","","","","","alltrim(JAI->JAI_CODIGO) == alltrim(cCodPro) .and. alltrim(JAI->JAI_FASE) == alltrim(cCodFas) .and.  JAI->JAI_DTNOR = dData",""})

    For i:=1 to Len(aGravaSx)
		RecLock('SXB',.T.)
		For j:=1 To Len(aGravaSx[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aGravaSx[i,j])
			EndIf
		Next j
		SXB->(MsUnLock())
	Next i
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria a nova consulta padrao J02Eณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SXB")
SXB->( dbSetOrder(1))
if SXB->( !dbSeek("J02E") ) .and. lAgenda
	aEstrut  := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
	aGravaSx := {}
	aADD(aGravaSX,{"J02E","1","01","DB","Hora Fim Fase/PS","Hora Fim Fase/PS","Hora Fim Fase/PS","JAI",""})
	aADD(aGravaSX,{"J02E","2","01","01","Codigo P.s. + Codigo","Codigo P.s. + Codigo","S.a.t. Code + Stage",""})      
	aADD(aGravaSX,{"J02E","4","01","01","Codigo P.S.","Codigo P.S.","S.A.T. Code","JAI_CODIGO",""})                   
	aADD(aGravaSX,{"J02E","4","01","02","Codigo Fase","Codigo Etapa","Stage Code","JAI_FASE",""})
	aADD(aGravaSX,{"J02E","4","01","03","Data Prova","Fecha Prueba","Test Date","JAI_DTNOR",""})  
	aADD(aGravaSX,{"J02E","4","01","04","Hora Ate","A Hora","To Time","JAI_HRNATE",""})  
	aADD(aGravaSX,{"J02E","5","01","","","","","JAI->JAI_HRNATE     ",""})
	aADD(aGravaSX,{"J02E","6","01","","","","","alltrim(JAI->JAI_CODIGO) == alltrim(cCodPro) .and. alltrim(JAI->JAI_FASE) == cCodFas .and.  JAI->JAI_DTNOR = dData .and. alltrim(JAI->JAI_HRNDE) == cHoraI",""})

    For i:=1 to Len(aGravaSx)
		RecLock('SXB',.T.)
		For j:=1 To Len(aGravaSx[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aGravaSx[i,j])
			EndIf
		Next j
		SXB->(MsUnLock())
	Next i
endif
      
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria a nova consulta padrao JA1003ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SXB")
SXB->( dbSetOrder(1))
if SXB->( !dbSeek("JA1003") )
	aEstrut  := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
	aGravaSx := {}
	aADD(aGravaSX,{"JA1003","1","01","DB","Candidatos"   ,"Candidatos"    ,"Candidatos"    ,"JA1"                                          ,""})
	aADD(aGravaSX,{"JA1003","2","01","01","Cod.inscric." ,"Cod.inscrip."  ,"Regist. Code"  ,""                                             ,""})      
	aADD(aGravaSX,{"JA1003","4","01","01","Cod.inscric." ,"Cod.inscrip."  ,"Regist. Code"  ,"JA1_CODINS"                                   ,""})                   
	aADD(aGravaSX,{"JA1003","4","01","02","Pr.Seletivo"  ,"Pr.Seleccion " ,"S.A.T."        ,"JA1_PROSEL"                                   ,""})
	aADD(aGravaSX,{"JA1003","4","01","03","Nome"         ,"Nombre"        ,"Name"          ,"JA1_NOME"                                     ,""})  
	aADD(aGravaSX,{"JA1003","5","01",""  ,""             ,""              ,""              ,"JA1->JA1_CODINS"                              ,""})
	aADD(aGravaSX,{"JA1003","6","01",""  ,""             ,""              ,""              ,"alltrim(JA1->JA1_PROSEL) == alltrim(cCodPro)" ,""})
    For i:=1 to Len(aGravaSx)
		RecLock('SXB',.T.)
		For j:=1 To Len(aGravaSx[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aGravaSx[i,j])
			EndIf
		Next j
		SXB->(MsUnLock())
	Next i
endif

RestArea(aArea)
Return