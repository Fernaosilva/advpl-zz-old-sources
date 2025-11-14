#INCLUDE "PROTHEUS.CH"   
#INCLUDE "TBICONN.CH"
#INCLUDE "ACAA160.CH"
#INCLUDE "RWMAKE.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ ACAA160  ณ Autor ณ Cesar Augusto Bianchi ณ Data ณ 14/08/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณObjetivos ณ Essa rotina, com base na nota de cada candidato e de acordoณฑฑ
ฑฑณ          ณ com as opcoes de cursos, identifica os candidatos aprovadosณฑฑ
ฑฑณ          ณ que devem ser chamados para a realizacao da matricula ou   ณฑฑ
ฑฑณ          ณ inscricao para a proxima fase do Processo Seletivo.        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACAA160()                                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAGE - Processo Seletivo                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณCesarBianchiณ14.08.08ณ151907ณRotina foi re-desenvolvida integralmente. ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function ACAA160()               
//:Variaveis flag
Local   lOk 		:= .F.	   								//Flag para controlar a execucao do processamento.
Local cRelDir		:= __RELDIR                             // diretorio de impressao do usuario
Private cAcProc     := AC160MVPRO()				        	//Numero do processamento de chamadas
Private lAgenda 	:= ACUPD32()  							//Flag para controlar se possui a melhoria do PS c/ agendamento UPDGE32
Private lClaGer 	:= .F.      							//Flag para controlar se possui a melhoria da Classificacao Geral UPDGE35
Private lConIns 	:= .F.									//Flag para verificar se controla a numeracao Inscriacao De/Ate
Private aAreaPe 	:= {}									//Array para controlar as areas em aberto antes da execucao do Ponto. Ent
//:Variaveis gerais para o processamento
Private cCodPro 	:= Space(TamSx3('JA6_CODIGO')[1])  	//Cod Processo Seletivo
Private cCodFas 	:= Space(TamSx3('JAI_FASE')[1])	   	//Cod Fase
Private cCodCha 	:= Space(TamSx3('JAC_CODCHA')[1])  	//Cod Num Chamada 
Private cInscDe 	:= Space(TamSx3('JA1_CODINS')[1])  	//Cod Inscricao De.
Private cInscAt 	:= Space(TamSx3('JA1_CODINS')[1])  	//Cod Inscricao Ate.
Private dData   	:= CTOD('  /  /    ')			   		//Data da Fase	
Private cCodOpc 	:= Space(2)						   		//Cod Opcao do curso.
Private lMsErroAuto	:= .F. 									//Para controle de execucao da Ac490AluProv	
Private cAgenda		:= ''									//Variavel de controle para liberar os campos Hora De/Ate
Private cHoraI  	:= ''       							//Hora inicio do PS selecionaod
Private cHoraF  	:= ''      		 						//Hora Fim do PS selecionado
Private cForca  	:= ''       							//Forca Recalculo SIM/NAO
Private cConIns 	:= ''									//Controla nro inscricao SIM/NAO
Private aChamada	:= {''}     							//Array com os numeros de chamada possiveis.
Private aOpcao  	:= {''}     							//Array com as quantidades de opcoes possiveis.
Private lAltOpc 	:= .F.      							//Flag de controle do bloco bChange, do objeto oCmbOpc
Private lAltCha 	:= .F.									//Flag de controle do bloco bChange, do objeto oCmbCha
Private lForca      := .F.									//Flag para controle do combo Forca Recalculo  
Private cPath   	:= GetMv("MV_RELT")               		//Diretorio default dos relatorios gerados em disco
Private cNomeArq 	:= "Ac160Log"                     		//Nome do arquivo de log
Private cExtArq  	:= ".##R"                         		//Extensao default microsiga para arquivos de relatorio
Private cArquivo 	:= ""						     		//Caminho completo + extensao do arquivo de log
//:Variaveis dos objetos graficos
Private oDlgWiz1											//Objeto tipo "Dialog" (Formulario)
Private oDlgWiz2											//Objeto tipo "Dialog" (Formulario)
Private oDlglgWiz3											//Objeto tipo "Dialog" (Formulario)
Private oBox1   											//Objeto tipo "Box" do formulario oDlgWiz1 
Private oBox2												//Objeto tipo "Box" do formulario oDlgWiz2
Private oSayWiz1											//Objeto tipo "Say" - "Formulario oDlgWiz1"  
Private oSayPS												//Objeto tipo "Say" - "Cod do PS" 
Private oSayAge												//Objeto tipo "Say" - "Processo Agendado" 
Private oSayFas												//Objeto tipo "Say" - "Fase"
Private oSayDt												//Objeto tipo "Say" - "Data"
Private oSayHri												//Objeto tipo "Say" - "Hora De"
Private oSayHrf												//Objeto tipo "Say" - "Hora Ate"
Private oSayCha												//Objeto tipo "Say" - "Nro Chamada"
Private oSayFor												//Objeto tipo "Say" - "Forca Recalculo" 
Private oSayOpc												//Objeto tipo "Say" - "Opcao" 
Private oSayIns												//Objeto tipo "Say" - "Cont. Nro Chamada" 
Private oSayIde												//Objeto tipo "Say" - "Cod. Inscricao De:"
Private oSayIAt												//Objeto tipo "Say" - "Cod. Inscricao Ate:" 
Private oGetPS												//Objeto tipo "Get" - "Cod do PS"
Private oGetFas												//Objeto tipo "Get" - "Fase"
Private oGetDt												//Objeto tipo "Get" - "Data"              
Private oGetHri												//Objeto tipo "Get" - "Hora De"
Private oGetHrf												//Objeto tipo "Get" - "Hora Ate"
Private oGetIde												//Objeto tipo "Get" - "Cod. Inscricao De"
Private oGetIAt												//Objeto tipo "Get" - "Cod. Inscricao Ate"
Private oCmbOpc												//Objeto tipo "Combo" - "Opcao"
Private oCmbCha												//Objeto tipo "Combo" - "Nro Chamada"
Private oCmbFor												//Objeto tipo "Combo" - "Forca Recalculo
Private oCmbAge												//Objeto tipo "Combo" - "Processo Agendado"  
Private oCmbIns												//Objeto tipo "Combo" - "Controla Nro chamada"
Private oBtn1												//Objeto tipo "Botao" - "Cancelar" do formulario oDlglgWiz1    
Private oBtn2												//Objeto tipo "Botao" - "Prosseguir" do formulario oDlglgWiz1    
Private oBtn3												//Objeto tipo "Botao" - "Cancelar" do formulario oDlglgWiz2  
Private oBtn4												//Objeto tipo "Botao" - "Prosseguir" do formulario oDlglgWiz2  


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAjuse do dicionario de dados                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AjustaSx()

// PE para definir diretorio do usuario onde deseja gravar o relatorio
If ExistBlock("AC160Dir")
	cPath := ExecBlock("AC160Dir", .T., .T., {cPath})
EndIf
cArquivo := cPath + cNomeArq + cExtArq	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se possui a UPDGE35 (classificacao geral)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lClaGer := iif(JAV->(FieldPos('JAV_POSIPR')) > 0,.T.,.F.)
                                      
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe a interface tipo Wizard                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lOk := A160Wizard() .and. A160GabEx()
   
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se esta utilizando Forca Rec. com cand. matriculadoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lOk .and. lForca .and. A160MatAlu()
   	Aviso(STR0018,STR0062 + STR0063 + STR0064,{STR0065})
 	Return
elseif lOk .and. lForca .and. !A160MatAlu()
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExibe msg de Alerta ao usuario, pedindo confirmacao do forca recalculoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	if Aviso(STR0018,STR0066 + STR0067,{STR0068,STR0022}) == 2
	   	Return 
	endif
endif

if lOK 	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณTrava cursor enquanto processa chamadas      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	CursorWait()
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณElimina o arquivo de log de procesamentos ant|
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if File(cArquivo)
	 	FErase(cArquivo)
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณReinicia o Proc. Chamadas se o forca rec. SIMณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Processa({|| A160ReiPro(), STR0061 + cCodPro })
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMarca o campo JAI_CONTRO - Controle Cod. Inscณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Processa({|| A160ConIns(), STR0052})

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณReprova todos os cand. que zeraram no PSณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Processa({|| A160RepZer(), STR0037})
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExecuta os controles de Desclassificacao     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Processa({|| A160Descla(), STR0037})
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExecuta a ordenacao dos candidatos Aptos     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Processa({|| A160Ordena(), STR0038})
 	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDefine os status finais dos candidatos no PS ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Processa({|| A160Class() , STR0042})
	          
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณHabilita os candidatos para a proxima fase   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Processa({|| A160ProxF(), STR0043}) 
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRealiza as mats. automaticas dos aprovados   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Processa({|| A160MatAut(),STR0044})  
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDefine posicao geral dos cands no PS UPDGE35 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Processa({|| A160ClaGer(),STR0045})	
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณLibera cursor ao termino dos processamentos  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CursorArrow() 
    __RELDIR  := cPath // diretorio utilizado no OurSpool          
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExibe mensagem de alerta ao usuario sobre fimณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                     
	If MsgYesNo(STR0011+" "+STR0012)  
		OurSpool(cNomeArq)
	Endif
	//volta diretorio padrao
	__RELDIR := cRelDir	
endif
	
Return
     

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160WizardบAutor  ณCesar A. Bianchi    บ Data ณ  14/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta a interface tipo wizard p/ guiar o usuario no processoบฑฑ
ฑฑบ          ณde execucao da rotina de "Processamento de Chamadas". Substiบฑฑ
ฑฑบ          ณtuido do tipo "Pergunte" original na funcao anterior ao re- บฑฑ
ฑฑบ          ณdesenvolvimento.  										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Processo Seletivo                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160Wizard()
Local aSize		:= {}   		 		//Controle de dimensoes de objetos, conforme resolucao de video.
Local aPosObj	:= {}    		 		//Controle de dimensoes de objetos, conforme resolucao de video.
Local aObjects	:= {}    		 		//Controle de dimensoes de objetos, conforme resolucao de video.
Local aInfo		:= {}    		   		//Controle de dimensoes de objetos, conforme resolucao de video.
Local aYesNo    := {'',STR0033,STR0032}	//Array NAO/SIM para auxilio nos objetos do tipo comboBox	
Local nPasso    := {}	  				//Utilizado para controlar a opcao escolhida dentro da wizard. 
Local lRet      := .F.     		   		//Flag Utilizado para o retorno da funcao de wizard

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalcula a dimensao dos objetosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSize  := MsAdvSize(.T.)
AAdd( aObjects, { 100,30,.T.,.T. } )
AAdd( aObjects, { 100,70,.T.,.T. } )
aInfo  := { aSize[1],aSize[2],aSize[3],aSize[4], 0, 0 }
aPosObj:= MsObjSize( aInfo, aObjects, .T. ) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se possui a updge32 (melhoria PS com agendamento)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lAgenda
	cHoraI := Space(TamSx3('JAI_HRNDE')[1])
	cHoraF := Space(TamSx3('JAI_HRNATE')[1])
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ       Monta os objetos de interface grafica do Formulario 01            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
                                                          
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFormulario Principal, tipo "wizard" - Objeto oDlgWiz1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgWiz1:= MSDIALOG():Create()
oDlgWiz1:cName     := "oDlgWiz1"
oDlgWiz1:cCaption  := STR0001 //Processamento de Chamadas.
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
oSayWiz1:cCaption 	:= STR0002 + STR0003 + STR0004 + STR0005 //+ STR0055 + STR0056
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
oBtn1:cCaption 	:= STR0022 //Cancelar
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
oBtn2:cCaption 	:= STR0023 //Avancar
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
oDlgWiz2:nHeight   := 400
oDlgWiz2:lShowHint := .F.
oDlgWiz2:lCentered := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBox do formulario oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBox2:= TGROUP():Create(oDlgWiz2)
oBox2:cName 	   := "oBox2"
oBox2:cCaption     := STR0024 //"Defina os parametros do Processo Seletivo a ser executado: "
oBox2:nLeft 	   := 15
oBox2:nTop  	   := 15
oBox2:nWidth 	   := 340
oBox2:nHeight 	   := 310
oBox2:lShowHint    := .F.
oBox2:lReadOnly    := .F.
oBox2:Align        := 0
oBox2:lVisibleControl := .T.  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Say "Cod PS" do oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayPS:= TSAY():Create(oDlgWiz2)
oSayPS:cName		:= "oSayPS"
oSayPS:cCaption 	:= STR0025 //Cod PS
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
oSayAge:cCaption 	:= STR0034 //Ps Agendado ?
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
oSayFas:cCaption 	:= STR0026 //Fase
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
oSayDt:cCaption 	:= STR0027 //Data:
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
oSayHri:cCaption 	:= STR0028  //Hora De:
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
oSayHrf:cCaption 	:= STR0029 //Hora Ate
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

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Say - "Opcao" do oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayOpc:= TSAY():Create(oDlgWiz2)
oSayOpc:cName		:= "oSayOpc"
oSayOpc:cCaption 	:= STR0036 //Opcao
oSayOpc:nLeft 		:= 25//180
oSayOpc:nTop 		:= 160
oSayOpc:nWidth 		:= 100
oSayOpc:nHeight 	:= 15
oSayOpc:lShowHint 	:= .F.
oSayOpc:lReadOnly 	:= .F.
oSayOpc:Align 		:= 0
oSayOpc:lVisibleControl  := .T.
oSayOpc:lWordWrap 	  	 := .F.
oSayOpc:lTransparent 	 := .F.  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Say - "Nro Chamada" do oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayCha:= TSAY():Create(oDlgWiz2)
oSayCha:cName		:= "oSayHri"
oSayCha:cCaption 	:= STR0031 //Nro Chamada
oSayCha:nLeft 		:= 180
oSayCha:nTop 		:= 160
oSayCha:nWidth 		:= 100
oSayCha:nHeight 	:= 15
oSayCha:lShowHint 	:= .F.
oSayCha:lReadOnly 	:= .F.
oSayCha:Align 		:= 0
oSayCha:lVisibleControl  := .T.
oSayCha:lWordWrap 	  	 := .F.
oSayCha:lTransparent 	 := .F.  
                         
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Say - "Forca Rec " do oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayFor:= TSAY():Create(oDlgWiz2)
oSayFor:cName		:= "oSayHri"
oSayFor:cCaption 	:= STR0030 //Forca Rec.
oSayFor:nLeft 		:= 25
oSayFor:nTop 		:= 200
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
oSayIns:cCaption 	:= STR0049 //Cont. Nro Chamada
oSayIns:nLeft 		:= 180
oSayIns:nTop 		:= 200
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
oSayIde:cCaption 	:= STR0050 //"Cod. Inscricao De:"
oSayIde:nLeft 		:= 25
oSayIde:nTop 		:= 240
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
oSayIAt:cCaption 	:= STR0051 //"Cod. Inscricao Ate:"
oSayIAt:nLeft 		:= 25
oSayIAt:nTop 		:= 280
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
oGetPs:bChange   := {|| A160Change(1)} 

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
oCmbAge:bChange   := {|| A160Change(2)}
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
oGetFas:bWhen     := {|| A160When(3)}
oGetFas:bChange   := {|| A160Change(3)}
 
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
oGetDt:bWhen     := {|| A160When(4)} 
oGetDt:bChange   := {|| A160Change(4)}
 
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
oGetHri:bWhen     := {|| A160When(5)}
oGetHri:bChange   := {|| A160Change(5)}         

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
oGetHrf:bWhen     := {|| A160When(6)} 
oGetHrf:bChange   := {|| A160Change(6)}               

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Combo - "Nro Opcao"  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                  
oCmbOpc:= TCOMBOBOX():Create(oDlgWiz2)
oCmbOpc:cName 	  := "oCmbOpc"
oCmbOpc:nLeft 	  := 85//240
oCmbOpc:nTop 	  := 158
oCmbOpc:nWidth 	  := 81
oCmbOpc:nHeight   := 21
oCmbOpc:lShowHint := .F.
oCmbOpc:lReadOnly := .F.
oCmbOpc:Align 	  := 0
oCmbOpc:cVariable := "cCodOpc"
oCmbOpc:bSetGet   := {|u| If(PCount()>0,cCodOpc:=u,cCodOpc) }
oCmbOpc:lVisibleControl := .T.
oCmbOpc:aItems    := aOpcao   
oCmbOpc:bWhen    := {|| A160When(7)}
oCmbOpc:bChange   := {|| A160Change(7) }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Combo - "Nro Chamada"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                  
oCmbCha:= TCOMBOBOX():Create(oDlgWiz2)
oCmbCha:cName 	  := "oCmbCha"
oCmbCha:nLeft 	  := 250
oCmbCha:nTop 	  := 158
oCmbCha:nWidth 	  := 90
oCmbCha:nHeight   := 21
oCmbCha:lShowHint := .F.
oCmbCha:lReadOnly := .F.
oCmbCha:Align 	  := 0
oCmbCha:cVariable := "cCodCha"
oCmbCha:bSetGet   := {|u| If(PCount()>0,cCodCha:=u,cCodCha) }
oCmbCha:lVisibleControl := .T.
oCmbCha:aItems    := aChamada   
oCmbCha:bWhen     := {|| A160When(8)}   
oCmbCha:bChange  := {|| A160Change(8)}
                            
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Combo - "Forca Recalculo"  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                  
oCmbFor:= TCOMBOBOX():Create(oDlgWiz2)
oCmbFor:cName 	  := "oCmbFor"
oCmbFor:nLeft 	  := 110
oCmbFor:nTop 	  := 198
oCmbFor:nWidth 	  := 56
oCmbFor:nHeight   := 21
oCmbFor:lShowHint := .F.
oCmbFor:lReadOnly := .F.
oCmbFor:Align 	  := 0
oCmbFor:cVariable := "cForca"
oCmbFor:bSetGet   := {|u| If(PCount()>0,cForca:=u,cForca) }
oCmbFor:lVisibleControl := .T.
oCmbFor:aItems    := aYesNo   
oCmbFor:bWhen     := {|| A160When(9)} 
oCmbFor:bChange   := {|| lForca := iif(oCmbFor:nAt == 3,.T.,.F. ) }          
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Combo - "Cont. Nro Chamada"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                  
oCmbIns:= TCOMBOBOX():Create(oDlgWiz2)
oCmbIns:cName 	  := "oCmbIns"
oCmbIns:nLeft 	  := 280
oCmbIns:nTop 	  := 198
oCmbIns:nWidth 	  := 59
oCmbIns:nHeight   := 21
oCmbIns:lShowHint := .F.
oCmbIns:lReadOnly := .F.
oCmbIns:Align 	  := 0
oCmbIns:cVariable := "cConIns"
oCmbIns:bSetGet   := {|u| If(PCount()>0,cConIns:=u,cConIns) }
oCmbIns:lVisibleControl := .T.
oCmbIns:aItems    := aYesNo   
oCmbIns:bWhen     := {|| A160When(10)} 
oCmbIns:bChange   := {|| lConIns := oCmbIns:nAt == 3 } 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Get - "Cod Ins De:"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู   
oGetIde:= TGET():Create(oDlgWiz2)
oGetIde:cName 	  := "oGetIde"
oGetIde:nLeft 	  := 150
oGetIde:nTop 	  := 238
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
oGetIde:bWhen     := {|| A160When(11)} 
oGetIde:bChange   := {|| A160Change(11)}    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjeto Get - "Cod Ins Ate"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetIAt:= TGET():Create(oDlgWiz2)
oGetIAt:cName 	  := "oGetIAt"
oGetIAt:nLeft 	  := 150
oGetIAt:nTop 	  := 278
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
oGetIAt:bWhen     := {|| A160When(12)} 
oGetIAt:bValid    := {|| val(cInscDe) <= val(cInscAt)} 
                             
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBotao "Cancelar" do objeto oDlgWiz2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtn3:= TButton():Create(oDlgWiz2)
oBtn3:cName 	:= "oBtn3"
oBtn3:cCaption 	:= STR0022 //Cancelar
oBtn3:nLeft 	:= 283
oBtn3:nTop  	:= 335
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
oBtn4:cCaption 	:= STR0035 //Iniciar
oBtn4:nLeft 	:= 207
oBtn4:nTop  	:= 335
oBtn4:nHeight 	:= 25
oBtn4:nWidth 	:= 70
oBtn4:lShowHint := .F.
oBtn4:lReadOnly := .F.
oBtn4:Align 	:= 0
oBtn4:bAction 	:= {||( iif(A160ParVal(@nPasso),oDlgWiz2:End(),Nil) )}  
       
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
ฑฑบPrograma  ณA160When  บAutor  ณCesar A. Bianchi    บ Data ณ  15/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao do tipo "When" que realiza a liberacao/bloqueio da   บฑฑ
ฑฑบ          ณedicao das gets e comboBox da oDlzWiz2. Valida sempre consi-บฑฑ
ฑฑบ          ณdeirando o campo anterior.                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบVariaveis ณlAgenda     - Possui a melhoria UPDGE32 (PS Agendado)       บฑฑ
ฑฑบ          ณoCmbAge:nAt - Combo PS Agendado. 2=NAO, 3=SIM               บฑฑ
ฑฑบ          ณcCodPro     - Codigo do PS                                  บฑฑ
ฑฑบ          ณcCodFas     - Codigo da Fase do PS                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Processo Seletivo                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160When(nCampo)
Local lRet    := .F.			//Flag de retorno da funcao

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
    
   	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCarrega as comboBox - "Opcao" - "Nro Chamada"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
    if JAI->(dbSeek(xFilial('JAI')+PADR(cCodPro,TamSX3("JA8_CODIGO")[1])))
		if !lAltOpc
	   	    A160Opcao(cCodPro)
			A160Chamad(cCodPro)		    
   		 endif	
	endif
        
//::Data    
elseif nCampo == 4		
    lRet := !Empty(cCodFas) .and. JAI->(dbSeek(xFilial('JAI')+ PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) + PADR(cCodFas, TamSx3("JA8_FASE")[1]) ))

//::Hora De
elseif nCampo == 5		
	lRet := lAgenda .and. oCmbAge:nAt == 3 .and. !Empty(dData) .and. A160DTVAL()

//::Hora Ate
elseif nCampo == 6		
	lRet := lAgenda .and. oCmbAge:nAt == 3 .and. !Empty(cHoraI) .and. A160HRVAL(1)       
		
//::Opcao
elseif nCampo == 7		
	if lAgenda .and. oCmbAge:nAt == 3
		lRet := !Empty(cHoraF) .and. A160HRVAL(2)
	else
		lRet := !Empty(cCodFas) .and. JAI->(dbSeek(xFilial('JAI')+ PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) + PADR(cCodFas, TamSx3("JA8_FASE")[1]) ))
		lAltOpc := lRet 
	endif
	
//::Nro Chamada
elseif nCampo == 8		
   lRet := lAltOpc  .and. !Empty(cCodOpc)  
           
//::Forca Recalculo
elseif nCampo == 9		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se ja rodou processamento antes para esta chamada.   ณ
	//ณSe chamada for superior a 1 nao permite forca recalculo       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lAltCha .and. !Empty(cCodCha) .and. A160RecVal()
		lRet := .T.
    else
        lRet := .F.
        oCmbFor:nAt := 2 //Nao
        oCmbFor:Refresh()
        
    endif

//::Controla nro chamada
elseif nCampo == 10
	lRet := lAltCha

//::Num Inscri. De	
elseif nCampo == 11
    lRet := iif(oCmbIns:nAt == 3,.T.,.F.)
    dbSelectArea('JA1')
                  
//::Num Inscri. Ate.    
elseif nCampo == 12
    lRet := iif(oCmbIns:nAt == 3,.T.,.F.) .and. !Empty(cInscDe) .and. alltrim(JA1->(Posicione('JA1',1,xFilial('JA1')+cInscDe,"JA1_PROSEL"))) == alltrim(cCodPro)
    
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160ChangeบAutor  ณCesar A. Bianchi    บ Data ณ  18/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza as consequencias da alteracao de um campo presente  บฑฑ
ฑฑบ          ณna Wizard oDlgWiz2. Limpa todas as variaveis dos objetos    บฑฑ 
ฑฑบ          ณsucessores ao campo modificado.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Processo Seletivo                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160Change(nCampo)
              
//::Cod Processo Seletivo
if nCampo == 1
	dData  := CTOD("  /  /    ")
	if lAgenda
   		cHoraI := Space(TamSx3('JAI_HRNDE')[1])
   		cHoraF := Space(TamSx3('JAI_HRNATE')[1])
	endif                                      
	cCodOpc := Space(2)	
	cCodCha := Space(TamSx3('JAC_CODCHA')[1])
	oCmbFor:nAt := 1
	cForca  := ""
	lForca := .F.
	lAltOpc := .F.
    lAltCha := .F.    
    oCmbIns:nAt := 2
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1])
                
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCarrega as comboBox - "Opcao" - "Nro Chamada"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
    if JAI->(dbSeek(xFilial('JAI')+PADR(cCodPro,TamSX3("JA8_CODIGO")[1])))
		if !lAltOpc
	   	    A160Opcao(cCodPro)
			A160Chamad(cCodPro)		    
   		 endif	
	endif
    
//::PS c/ Agendamento
elseif nCampo == 2                           
	cCodFas := Space(TamSx3('JAI_FASE')[1])		
	dData  := CTOD("  /  /    ")
	if lAgenda
   		cHoraI := Space(TamSx3('JAI_HRNDE')[1])
   		cHoraF := Space(TamSx3('JAI_HRNATE')[1])
	endif                                      
	cCodOpc := Space(2)	
	cCodCha := Space(TamSx3('JAC_CODCHA')[1])
	cForca  := ""
	lForca := .F.
	lAltOpc := .F.
    lAltCha := .F.
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1]) 
    
   	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCarrega as comboBox - "Opcao" - "Nro Chamada"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
    if JAI->(dbSeek(xFilial('JAI')+PADR(cCodPro,TamSX3("JA8_CODIGO")[1])))
		if !lAltOpc
	   	    A160Opcao(cCodPro)
			A160Chamad(cCodPro)		    
   		 endif	
	endif

//::Fase	
elseif nCampo == 3
	dData  := CTOD("  /  /    ")
	if lAgenda
   		cHoraI := Space(TamSx3('JAI_HRNDE')[1])
   		cHoraF := Space(TamSx3('JAI_HRNATE')[1])
	endif                                      
	cCodOpc := Space(2)	
	cCodCha := Space(TamSx3('JAC_CODCHA')[1])
	oCmbFor:nAt := 1
	cForca  := ""
	lForca := .F.
	lAltOpc := .F.
    lAltCha := .F.
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1]) 
    
//::Data	
elseif nCampo == 4
	if lAgenda
   		cHoraI := Space(TamSx3('JAI_HRNDE')[1])
   		cHoraF := Space(TamSx3('JAI_HRNATE')[1])
	endif                                      
	cCodOpc := Space(2)	
	cCodCha := Space(TamSx3('JAC_CODCHA')[1])
	oCmbFor:nAt := 1
	cForca  := ""
	lForca := .F.
	lAltOpc := .F.
    lAltCha := .F.
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1])
    
//::Hora De    		
elseif nCampo == 5
	if lAgenda
   		cHoraF := Space(TamSx3('JAI_HRNATE')[1])
	endif                                      
	cCodOpc := Space(2)	
	cCodCha := Space(TamSx3('JAC_CODCHA')[1])
	oCmbFor:nAt := 1
	cForca  := ""
	lForca := .F.
	lAltOpc := .F.
    lAltCha := .F.
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1])
    
//::Hora Ate    
elseif nCampo == 6
	cCodOpc := Space(2)	
	cCodCha := Space(TamSx3('JAC_CODCHA')[1])
	oCmbFor:nAt := 1
	cForca  := ""
	lForca := .F.
	lAltOpc := .F.
    lAltCha := .F.
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1])
	 
//::Opcao    
elseif nCampo == 7
	oCmbFor:nAt := 1
	cForca  := ""		
   	lForca := .F.
    lAltOpc := .T.
    lAltCha := .F.
	oCmbIns:nAt := 2
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1])
	 
//::Nro Chamada    
elseif nCampo == 8
	oCmbFor:nAt := 1
	cForca  := ""
	lForca := .F.
	lAltOpc := .T.
    lAltCha := .T.
   	oCmbIns:nAt := 2
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1])

//::Forca Recalculo
elseif nCampo == 9
   	oCmbIns:nAt := 2
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1])

//::Controle Nro Chamada
elseif nCampo == 10
    cInscDe := Space(TamSx3('JA1_CODINS')[1])
    cInsAte := Space(TamSx3('JA1_CODINS')[1])

//::Cod Insc. De
elseif nCampo == 11
    cInsAte := Space(TamSx3('JA1_CODINS')[1])
    
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160ParValบAutor  ณCesar A. Bianchi    บ Data ณ  26/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o usuario alimentou todos os parametros necessa บฑฑ
ฑฑบ          ณrios na wizard do Processamento de Chamadas                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Processo Seletivo                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160ParVal(nPasso)
Local lRet := .F.      //Flag de retorno da funcao
           
if Empty(cCodPro) .or. Empty(cCodFas) .or. Empty(cCodOpc) .or. Empty(cCodCha)
	lRet := .F.
	msgInfo(STR0024) //"Parametros nulos ou invแlidos "
elseif val(cCodCha) > 1 .and. oCmbFor:nAT == 3
	lRet := .F.
	Aviso(STR0018,STR0048,{STR0017}) //Nao e permitido a execucao do pocessamento para segunda (ou posterior) ..
else
	nPasso := 3
	lRet := .T.
endif

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160Opcao บAutor  ณCesar A. Bianchi    บ Data ณ  18/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega a comboBox "Opcao" conforme o PS escolhido          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Processo Seletivo                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160Opcao(cCodPro)
Local nTotOpcao := Posicione('JA6',1,xFilial('JA6')+cCodPro,"JA6_MAXOPC") //Total de opcoes permitidas para o PS
Local nI := 0                                                             //Controle do laco For/Next
Local cAux := ''                                                          //Variavel auxiliar p/ acresentar o zeros a esqueda 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona item no array aOpcao, ate atingir o maximo de opcoes permitidas no PSณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aOpcao := {''}
For nI := 1 to nTotOpcao
	cAux := alltrim(str(nI))
	aAdd(aOpcao,iif(len(cAux)=1,"0"+cAux,cAux))
Next nI 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza a comboBox com o array aOpcaoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oCmbOpc:aItems := aOpcao
oCmbOpc:Refresh()

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160ChamadบAutor  ณCesar A. Bianchi    บ Data ณ  18/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega a comboBox "Nro Chamada" conforme o PS escolhido    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Processo Seletivo                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160Chamad(cCodPro)
Local cQuery := ""        			//Para uso na elaboracao de areas temporaris

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca todos os codigos de nro chamada referentes ao PS e adiciona no vetor aChamadaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT JAC.JAC_CODCHA CODCHA FROM " + retsqlname('JAC') + " JAC "
cQuery += " WHERE JAC.JAC_FILIAL = '" + xFilial('JAC') + "' " 
cQuery += " AND JAC.JAC_CODIGO = '" + cCodPro + "' " 
cQuery += " AND JAC.D_E_L_E_T_ <> '*' " 
cQuery += " ORDER BY JAC.JAC_ITEM ASC "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
aChamada := {''}

While TCQ->(!Eof())
	aAdd(aChamada,alltrim(TCQ->CODCHA))     
	TCQ->(dbSkip())
EndDo
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza a comboBox com o array aChamadaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oCmbCha:aItems := aChamada   
oCmbCha:Refresh() 

Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160DTVAL บAutor  ณCesar A. Bianchi    บ Data ณ  18/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a data digitada na wizard do Processamento de Chamadaบฑฑ
ฑฑบ          ณSomente para ambientes que possuem a UPDGE32                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Processo Seletivo                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160DtVal()
Local lRet 		:= .F.  		//Flag de retorno da funcao
Local cQuery	:= ""			//Para uso na elaboracao de areas temporaris
                                                      
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca a data na JAI correspondente a este PSณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JAI') + " JAI "
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "' "
cQuery += " AND JAI.JAI_CODIGO = '" + cCodPro + "' " 
cQuery += " AND JAI.JAI_FASE = '" + cCodFas + "' " 
cQuery += " AND JAI.JAI_DTNOR = '" + dtos(dData) + "' " 
cQuery += " AND JAI.D_E_L_E_T_ <> '*' "  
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
ฑฑบPrograma  ณA160HrVal บAutor  ณCesar A. Bianchi    บ Data ณ  18/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a hora De/Ate digitada na wizard do Processamento de บฑฑ
ฑฑบ          ณChamadas. Somente para ambientes que possuem a UPDGE32.     บฑฑ 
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
Static Function A160HrVal(nOpcx)
Local lRet   := .F.			//Flag de controle para o retorno da funcao
Local cQuery := ""			//Para uso na elaboracao de areas temporarias
         
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca pela hora digitada na JAI correspondente ao PSณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JAI') + " JAI "
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "' "
cQuery += " AND JAI.JAI_CODIGO = '" + cCodPro + "' " 
cQuery += " AND JAI.JAI_FASE = '" + cCodFas + "' " 
cQuery += " AND JAI.JAI_DTNOR = '" + dtos(dData) + "' " 
cQuery += " AND JAI.JAI_HRNDE = '" + cHorai + "' " 
if nOpcx == 2
    cQuery += " AND JAI.JAI_HRNATE = '" + cHoraf + "' " 	
endif 
cQuery += " AND JAI.D_E_L_E_T_ <> '*' "  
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
ฑฑบPrograma  ณA160RecValบAutor  ณCesar A. Bianchi    บ Data ณ  18/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se habilita ou nao a opcao "Forca Recalculo" conformeบฑฑ
ฑฑบ          ณparametros e historico de processamentos anteriores.        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณO Parametro "forca recalculo" somente deve estar disponivel บฑฑ
ฑฑบ          ณquando o Nro da Chamada e da ocpao for 01, pois em opcoes suบฑฑ
ฑฑบ          ณperiores nao ha necessidade da sua utilizacao.              บฑฑ
ฑฑบ          ณO Parametro "Forca Recalculo" tem o contexto de reiniciar doบฑฑ
ฑฑบ          ณzero todo o processamento de chamadas.					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160RecVal()
Local lRet   	:= .F.				//Flag de controle para o retorno da funcao
Local cQuery 	:= ""				//Para uso na elaboracao de areas temporarias
Local lPriCha	:= A160PriCha()     //Flag que controla se esta eh a primeira fase deste PS
                      
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTrava o cursor do mouse.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorWait()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณForca recalculo e permitido apenas para:  |
//|"Primeira Chamada" e "Primeira Opcao"     ณ
//ณindependente da opcao desejada.           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lPriCha
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se possui ao menos 1 candidato ja aprovado nesta opcao do vestibularณ
	//ณPara isto, faz monta uma query considerando apenas a Opcao definida na wizardณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := "SELECT COUNT(*) TOTAL FROM " 
	cQuery += retsqlname('JAV') + " JAV, " 
	cQuery += retsqlname('JAX') + " JAX  " 	
	cQuery += " WHERE JAV.JAV_FILIAL = '" + xFilial('JAV') + "' "
	cQuery += " 	AND JAX.JAX_FILIAL = '" + xFilial('JAX') + "' " 
	cQuery += " 	AND JAV.JAV_CODPRO = '" + cCodPro + "' " 
	cQuery += " 	AND JAV.JAV_CODFAS = '" + cCodFas + "' " 
	cQuery += " 	AND JAV.JAV_DTFASE = '" + DTOS(dData) + "'"
	if lAgenda
	     cQuery += " 	AND JAV.JAV_HIFASE = '" + cHoraI + "' " 
	     cQuery += " 	AND JAV.JAV_HFFASE = '" + cHoraF + "' " 
	endif
	cQuery += "     AND JAV.JAV_CHAMAD <> ' ' " 
	cQuery += "     AND JAV.JAV_CODCAN = JAX.JAX_CODCAN "  
	cQuery += "     AND JAV.JAV_CODCUR = JAX.JAX_CODCUR " 
	cQuery += "     AND JAX.JAX_ITEM = '" + cCodOpc + "' " 
	cQuery += " 	AND JAV.D_E_L_E_T_ <> '*' "
	cQuery += " 	AND JAX.D_E_L_E_T_ <> '*' " 
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
	lRet := iif(TCQ->TOTAL > 0,.T.,.F.)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLibera Cursor do mouseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorArrow()

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160ReiProบAutor  ณCesar A. Bianchi    บ Data ณ  14/10/08   บฑฑ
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
ฑฑบ          ณatraves do SGDB. Desta forma, todo a funcao foi transformadaบฑฑ
ฑฑบ          ณutilizando-se RecLock, pois alguns clientes possuem o SGBD  บฑฑ
ฑฑบ          ณmal configurado.					                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160ReiPro()
Local aArea    := getArea()       	//Controle da area aberta
Local cQuery   := ""              	//Variavel para elaboracao de queries/areas
Local cStatAnt := A160StaAnt()    	//Contem o status do candidato antes do proc. de gabarito (Free, etc)
Local lMatAlu  := A160MatAlu()    	//Flag para controlar se existem candidatos ja matriculados atraves deste PS

if lForca .and. !lMatAlu
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMarca no arquivo de log que utilizou forca recalculo igual a SIMณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Acalog(cArquivo,Dtoc(date())+" "+Time()+" Processamento de chamadas executado com 'For็a Recalculo' igual a SIM")
	Acalog(cArquivo,Dtoc(date())+" "+Time()+" Reiniciando cแlculos, ordena็๕es e classificacao de todos os candidatos que comp๕e o PS")
	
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
					JAV->JAV_CHAMAD := ' '
					JAV->JAV_STATUS := ' ' 
					if lClaGer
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
		Endif    
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณIncrementa regua e pula para proximo candidatoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		IncProc(STR0061 + cCodPro)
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
			IncProc(STR0061 + cCodPro)
		EndDo
	endif		
endif

RestArea(aArea)	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160ConInsบAutor  ณCesar A. Bianchi    บ Data ณ  09/09/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMarca o campo JAI_CONTRO, responsavel por armazenar se o Proบฑฑ
ฑฑบ          ณcessamento de chamadas foi executado utilizando-se o intervaบฑฑ
ฑฑบ          ณlo "Cod. Inscricao De/Ate". Caso positivo, nao eh garantida บฑฑ
ฑฑบ          ณa eficacia da ordenacao/desempate JAV_POSICA e JAV_POSIPR,  บฑฑ
ฑฑบ          ณpois o cliente pode simular a ordenacao dos candidatos manu-บฑฑ
ฑฑบ          ณalmente. (Executa primeiro para 1 candidato especifico e de-บฑฑ
ฑฑบ          ณpois para os demais) 1=NAO,2=SIM                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160ConIns()
Local cQuery := ""			//Para uso na elaboracao de areas temporarias

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializa o arquivo de Logณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Acalog(cArquivo,Dtoc(date())+" "+Time()+" "+STR0057 + alltrim(cCodPro) + STR0058 + alltrim(cCodFas) + iif(lConIns,STR0059,STR0060))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGrava JAI_CONTRO        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT JAI.R_E_C_N_O_ REC FROM " + retsqlname('JAI') + " JAI "
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "'" 
cQuery += "    AND JAI.JAI_CODIGO = '" + cCodPro + "'" 
cQuery += "    AND JAI.JAI_FASE = '" + cCodFas + "'" 
cQuery += "    AND JAI.JAI_DTNOR = '" + DTOS(dData) + "'"
if lAgenda
	cQuery += " AND JAI.JAI_HRNDE = '" + cHoraI + "'" 
	cQuery += " AND JAI.JAI_HRNATE = '" + cHoraF + "'"
endif
cQuery += "    AND JAI.D_E_L_E_T_ <> '*' " 
cQuery += "    ORDER BY JAI.JAI_ITEM " 
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
dbSelectArea('JAI')
JAI->(dbSetOrder(1))
While TCQ->(!Eof())
   JAI->(dbGoTo(TCQ->REC))
   RecLock('JAI',.F.)
   JAI->JAI_CONTRO := iif(lConIns,'2','1') //1=NAO;2=SIM
   JAI->(msUnlock())
   TCQ->(dbSkip())
End
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)

Return
  
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160DesclaบAutor  ณCesar A. Bianchi    บ Data ณ  18/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza as analises em busca dos candidatos que estao enqua บฑฑ
ฑฑบ          ณdrados nos criterios de desclassificacao do processo selet. บฑฑ
ฑฑบ          ณAtualiza o status do candidato na JA1_STATUS com o valor 11 บฑฑ
ฑฑบ          ณpara candidatos desclassificados e JAX_STATUS igual a 11 p/ บฑฑ
ฑฑบ          ณopcoes desclassificadas.                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160Descla()
Local cQuery     := ""    		//Variavel auxiliar para elaboracao de areas temporarias
Local aCriterios := {}    		//Array com os criterios de desclassificacao
Local nI         := 0     		//Variavel auxiliar do laco For/Next
Local lAusente   := .F.			//Variavel flag que controla se o candidato esteve ausente.
Local lVerTipo1	 := .F.			//Variavel flag que controla se  ja verificou o tipo 1 (prova objetiva).
Local lVerTipo2  := .F.			//Variavel flag que controla se  ja verificou o tipo 2 (prova subjetiva).

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine o tamanho da regua de processamento.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT COUNT(*) TOTAL FROM " 
cQuery += retsqlname('JAV') + " JAV, " + retsqlname('JAX') + " JAX, " + retsqlname('JA1') + " JA1 "
cQuery += " WHERE JAV.JAV_FILIAL = '" + xFilial('JAV') + "' " 
cQuery += " 	AND JAX.JAX_FILIAL = '" + xFilial('JAX') + "'"
cQuery += " 	AND JA1.JA1_FILIAL = '" + xFilial('JA1') + "'"
cQuery += " 	AND JAX.JAX_CODCAN = JAV.JAV_CODCAN "
cQuery += "     AND JAX.JAX_ITEM = '" + cCodOpc + "'"                        	//Somente opcao marcada na wizard 
cQuery += "     AND JAX.JAX_CODCUR = JAV.JAV_CODCUR "
if !lForca
	cQuery += " 	AND JAX.JAX_STATUS NOT IN ('02','07','11') "  			   	 //Opcoes desclassificadas
	cQuery += "     AND JA1.JA1_STATUS NOT IN ('01','05','06','10','11') "  	 //Alunos desclassificados
else
	cQuery += " 	AND JAX.JAX_STATUS NOT IN ('07','11') "  			   		 //Opcoes desclassificadas
	cQuery += "     AND JA1.JA1_STATUS NOT IN ('05','06','10','11') "  	 		 //Alunos desclassificados
endif
cQuery += " 	AND JA1.JA1_CODINS = JAV.JAV_CODCAN " 
cQuery += " 	AND JAV.JAV_CODPRO = '" + cCodPro + "' " 
cQuery += " 	AND JAV.JAV_CODFAS = '" + cCodFas + "' " 
cQuery += " 	AND JAV.JAV_DTFASE = '" + DTOS(dData) + "' " 
if lAgenda
     cQuery += " 	AND JAV.JAV_HIFASE = '" + cHoraI + "' " 
     cQuery += " 	AND JAV.JAV_HFFASE = '" + cHoraF + "' " 
endif
If lConIns
	cQuery += " 	AND JAV.JAV_CODCAN BETWEEN '" + cInscDe + "' AND '" + cInscAt + "' " 
endif
cQuery += " 	AND JAV.D_E_L_E_T_ <> '*' "
cQuery += " 	AND JAX.D_E_L_E_T_ <> '*' "
cQuery += " 	AND JA1.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
ProcRegua(TCQ->TOTAL * 2)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
                          
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta todos os criterios de Desclassificacao e armazena no array aCriteriosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT JAI.JAI_CRIDS1 CRI1, JAI.JAI_CRIDS2 CRI2, JAI.JAI_CRIDS3 CRI3 FROM " + retsqlname('JAI') + " JAI " 
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "' " 
cQuery += " AND JAI.JAI_CODIGO = '" + cCodPro + "' "
cQuery += " AND JAI.JAI_FASE = '" + cCodFas + "' " 
cQuery += " AND JAI.JAI_DTNOR = '" + dtos(dData) + "' " 
If lAgenda
	cQuery += " AND JAI.JAI_HRNDE = '" + cHoraI + "' " 
    cQuery += " AND JAI.JAI_HRNATE = '" + cHoraF + "' "
endif
cQuery += " AND JAI.JAI_STATUS = '1' "  
cQuery += " AND JAI.D_E_L_E_T_ <> '*' " 
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
//Campo Criterio1
if !Empty(TCQ->CRI1)
	AADD(aCriterios,alltrim(TCQ->CRI1))
endif
//Campo Criterio2
if !Empty(TCQ->CRI2)
	AADD(aCriterios,alltrim(TCQ->CRI2))
endif
//Campo Criterio3
if !Empty(TCQ->CRI3)
	AADD(aCriterios,alltrim(TCQ->CRI3))
endif
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona os registros a analisar a desclassificacaoณ
//|Todos os candidatos inscritos no PS ou que estiverem|
//|no intervalo definido na wizard na opcao selecionada|
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT JAV.JAV_CODCAN CODCAN, JAV.JAV_CODCUR CODCUR, JAV.JAV_PONTUA PONTUA, JAV.JAV_CODGAB CODGAB "
cQuery += " FROM " + retsqlname('JAV') + " JAV, " + retsqlname('JAX') + " JAX, " + retsqlname('JA1') + " JA1 "
cQuery += " WHERE JAV.JAV_FILIAL = '" + xFilial('JAV') + "' "
cQuery += " 	AND JAX.JAX_FILIAL = '" +  xFilial('JAX') + "' "
cQuery += " 	AND JA1.JA1_FILIAL = '" +  xFilial('JA1') + "' "   
cQuery += " 	AND JAX.JAX_CODCAN = JAV.JAV_CODCAN "
cQuery += "     AND JAX.JAX_ITEM = '" + cCodOpc + "'"                   //Somente opcao marcada na wizard 
cQuery += "     AND JAX.JAX_CODCUR = JAV.JAV_CODCUR "
if !lForca
	cQuery += " 	AND JAX.JAX_STATUS NOT IN ('02','07','11') "  			   	 //Opcoes desclassificadas
	cQuery += "     AND JA1.JA1_STATUS NOT IN ('01','05','06','10','11') "  	 //Alunos desclassificados
else
	cQuery += " 	AND JAX.JAX_STATUS NOT IN ('07','11') "  			   		 //Opcoes desclassificadas
	cQuery += "     AND JA1.JA1_STATUS NOT IN ('05','06','10','11') "  	 		 //Alunos desclassificados
endif
cQuery += " 	AND JA1.JA1_CODINS = JAV.JAV_CODCAN " 
cQuery += " 	AND JAV.JAV_CODPRO = '" + cCodPro + "' " 
cQuery += " 	AND JAV.JAV_CODFAS = '" + cCodFas + "' " 
cQuery += " 	AND JAV.JAV_DTFASE = '" + dtos(dData) + "' " 
if lAgenda
     cQuery += " 	AND JAV.JAV_HIFASE = '" + cHoraI + "' " 
     cQuery += " 	AND JAV.JAV_HFFASE = '" + cHoraF + "' " 
endif 
If lConIns
	cQuery += " 	AND JAV.JAV_CODCAN BETWEEN '" + cInscDe + "' AND '" + cInscAt + "' " 
endif  
cQuery += " 	AND JA1.D_E_L_E_T_ <> '*' "
cQuery += " 	AND JAX.D_E_L_E_T_ <> '*' "
cQuery += " 	AND JAV.D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY JAV.JAV_CODCAN, JAV.R_E_C_N_O_ " 
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)

While TCQ->(!Eof())
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPara cada registro, verifica todos os criterios de desclassificacaoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nI := 1 to len(aCriterios)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAusencia                ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		if aCriterios[nI] == "1"
			lVerTipo1 := .F.
			lVerTipo2 := .F.   
			JAM->(dbSetOrder(1))
		  	JAM->( dbSeek(xFilial("JAM")+ TCQ->CODGAB ) )
		  	While JAM->(!Eof() .AND. JAM_FILIAL + JAM_CODGAB == xFilial("JAM")+ TCQ->CODGAB ) 
			  	
			  	If JAM->JAM_TIPO == "2" 
			  		If !lVerTipo2
						//::Pesquisa o arquivo Candidato x Respostas e verifica apontamentos em que o candidato esteve ausente
						cQuery := "SELECT COUNT(*) COMPAR FROM " + retsqlname('JAP') + " JAP "
						cQuery += " WHERE JAP.JAP_FILIAL = '" + xFilial('JAP') + "'" 
						cQuery += " AND JAP.JAP_CODCAN = '" + TCQ->CODCAN + "'"
						cQuery += " AND JAP.JAP_CODGAB = '" + TCQ->CODGAB + "'"
						cQuery += " AND (JAP.JAP_COMPAR = '2' OR JAP.JAP_COMPAR = ' ') "
						cQuery += " AND JAP.D_E_L_E_T_ = ' ' "
						cQuery := ChangeQuery(cQuery)
						iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
						dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .F.)
						lAusente := QRY->COMPAR > 0
						QRY->(dbCloseArea())
						
						//::Pesquisa o arquivo Candidato x Respostas, considerando que nao houve apontamento. Logo, o cand foi ausente.           
						if !lAusente
							cQuery := "SELECT COUNT(*) COMPAR FROM " + retsqlname('JAP') + " JAP "
							cQuery += " WHERE JAP.JAP_FILIAL = '" + xFilial('JAP') + "'" 
							cQuery += " AND JAP.JAP_CODCAN = '" + TCQ->CODCAN + "'"
							cQuery += " AND JAP.JAP_CODGAB = '" + TCQ->CODGAB + "'"
							cQuery += " AND JAP.D_E_L_E_T_ = ' ' "
							cQuery := ChangeQuery(cQuery)
							iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
							dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .F.)
							lAusente := QRY->COMPAR = 0
							QRY->(dbCloseArea())
						endif
						lVerTipo2 := .T.
					Endif
				Else
					If !lVerTipo1
						cQuery := "SELECT COUNT(*) COMPAR FROM " + retsqlname('JAA') + " JAA "
						cQuery += " WHERE JAA.JAA_FILIAL = '" + xFilial('JAA') + "'" 
						cQuery += " AND JAA.JAA_CODCAN = '" + TCQ->CODCAN + "'"
						cQuery += " AND JAA.JAA_CODGAB = '" + TCQ->CODGAB + "'"
						cQuery += " AND JAA.D_E_L_E_T_ = ' ' "
						cQuery := ChangeQuery(cQuery)
						iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
						dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .F.)
						lAusente := QRY->COMPAR = 0
						QRY->(dbCloseArea())
						lVerTipo1 := .T.
					Endif
			  	Endif		
		   		JAM->(dbSkip())
		   		
			End
			//::Se encontrou alguma evidencia de ausencia, desclassifica o candidato.
			if lAusente                 
				//::Atualiza a JA1
				A160STATUS(.T.,TCQ->CODCAN,cCodPro,cCodFas,'11',TCQ->CODCUR,'11',.T.)
				A160CHAM(TCQ->CODCAN,TCQ->CODCUR)
				exit
			endif
			
		   	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPontuacao Minima Geral (Pontuacao Corte)    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		elseif aCriterios[nI] == '2'
			//::Analisa a pontuacao de corte do curso x pontuacao do candidato
	        cQuery := " SELECT JA7.JA7_CODCUR CODCUR FROM "
		    cQuery += retsqlname('JA7') + " JA7, " + retsqlname('JAV') + " JAV "
		    cQuery += " WHERE JA7.JA7_FILIAL = '" + xFilial('JA7') + "' " 
		    cQuery += " AND JAV.JAV_FILIAL = '" + xFilial('JAV') + "' "
		    cQuery += " AND JAV.JAV_CODCAN = '" + TCQ->CODCAN + "' " 
		    cQuery += " AND JAV.JAV_CODCUR = '" + TCQ->CODCUR + "' "
		    cQuery += " AND JAV.JAV_CODFAS = '" + cCodFas + "' "  
	        cQuery += " AND JAV.JAV_CODCUR = JA7.JA7_CODCUR "
	        cQuery += " AND JA7.JA7_CODIGO = '" + cCodPro + "' "
	        cQuery += " AND JAV.JAV_PONTUA < JA7.JA7_CORTE " //Se pontuacao final menor que pontuacao de corte.
	        cQuery += " AND JAV.D_E_L_E_T_ <> '*' "
	        cQuery += " AND JA7.D_E_L_E_T_ <> '*' "
	        cQuery := ChangeQuery(cQuery)
			iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .F.)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCaso possua uma ou mais nota de corte valida, atualiza a JA1 e JAVณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
			if !Empty(QRY->CODCUR)
				While QRY->(!Eof())     
			     	//::Atualiza a JA1
			     	A160STATUS(.T.,TCQ->CODCAN,cCodPro,cCodFas,'02',TCQ->CODCUR,'11',.F.)
			 		QRY->(dbSkip())
			 	endDo
			endif
			QRY->(dbCloseArea())
				
		  
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPontuacao Minima Disciplina                     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		elseif aCriterios[nI] == '3'
			//::Verifica se o cand. teve pontuacao inferior a minima de cada disciplina
			cQuery := " SELECT COUNT(*) TOTAL FROM " 
			cQuery += retsqlname('JB4') + " JB4, " + retsqlname('JA8') + " JA8 "
			cQuery += " WHERE JB4.JB4_FILIAL = '" + xFilial('JB4') + "'" 
			cQuery += " AND JA8.JA8_FILIAL = '" + xFilial('JA8') + "'"
			cQuery += " AND JB4.JB4_PROCES = '" + cCodPro + "'" 
			cQuery += " AND JA8.JA8_CODIGO = JB4.JB4_PROCES " 
			cQuery += " AND JB4.JB4_FASE = '" + cCodFas + "'" 
			cQuery += " AND JA8.JA8_FASE = JB4.JB4_FASE " 
			cQuery += " AND JB4.JB4_CODCAN = '" + TCQ->CODCAN + "'"
			cQuery += " AND JB4.JB4_CODCUR = JA8.JA8_CODCUR "
			cQuery += " AND JB4.JB4_CODDIS = JA8.JA8_CODDIS "
			cQuery += " AND (JB4.JB4_PONTUA / JA8.JA8_PESO ) < JA8.JA8_PONMIN " 
			cQuery += " AND JA8.JA8_PONMIN >= 1 "
			cQuery += " AND JB4.D_E_L_E_T_ <> '*' "
			cQuery += " AND JA8.D_E_L_E_T_ <> '*' " 
			cQuery := ChangeQuery(cQuery)
			iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .F.)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCaso possua ao menos uma disciplina que nao atingiu a pontuacao minima, atualiza a JA1 e JAVณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if QRY->TOTAL > 0
				//::Atualiza a JA1
				A160STATUS(.T.,TCQ->CODCAN,cCodPro,cCodFas,'11',TCQ->CODCUR,'11',.T.)   
				Exit
			endif
		   	
		endif
	Next nI    
    
   	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPonto de entrada para controlar a desclassificacao do cand.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If ExistBlock("ACAA160A")
		aAreaPe := getArea()
		if ExecBlock("ACAA160A",.F.,.F.,{TCQ->CODCAN,cCodPro,cCodFas,TCQ->CODCUR,TCQ->PONTUA,TCQ->CODGAB,cCodCha,cCodOpc})
			RestArea(aAreaPe)
			//::Atualiza a JA1
			A160STATUS(.T.,TCQ->CODCAN,cCodPro,cCodFas,'11',TCQ->CODCUR,'11',.T.)
		endif
	EndIf
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIncrementa a regua e pula para a proxima Opcao/Candidatoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	IncProc(STR0037)
	TCQ->(dbSkip())
EndDo

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160OrdenaบAutor  ณCesar A. e Karen H. บ Data ณ  19/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a ordenacao (classificacao) por curso dos candidatosบฑฑ
ฑฑบ          ณque participaram do ProcessoSeletivo/Fase e nao foram des-  บฑฑ
ฑฑบ          ณclassificados. Nesta funcao estao inseridas as condicoes p/ บฑฑ
ฑฑบ          ณanalise do criterio de DESEMPATE.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑบObs:      ณEsta rotina realiza a execucao do desempate, elaborando uma บฑฑ
ฑฑบ          ณquery dinamicamente, conforme os criterios de desempate defiบฑฑ
ฑฑบ          ณnidos, deixando por conta do SGDB a ordenacao.              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160Ordena()
Local cQuery      := ""
Local lTemDiss    := A160Diss() 						//Variavel que controla se o PS teve questoes dissertativas
Local aDesemp     := A160Crit()							//Array com os criterios de desempate do PS/Fase/Data/Hora
Local aOrdem	  := {}                                 //Array com as ordens de desempate do curso no Processo Seletivo.
Local nI          := 0                                  //Variavel de controle do lacao For/Next
Local lUso        := .F.		 						//Flag para controle na elaboracao do indice dinamico da TRB		
Local aClassis	  := {}									//Array contendo os candidatos ja ordenados e desempatados.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona todos os cursos do Processo Seletivo para iniciar a classificacaoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT JA7.JA7_CODCUR CODCUR FROM " + retsqlname('JA7') + " JA7 " 
cQuery += " WHERE JA7.JA7_FILIAL = '" + xFilial('JA7') + "'"
cQuery += " 	AND JA7.JA7_CODIGO = '" + cCodPro + "'"
cQuery += " 	AND JA7.D_E_L_E_T_ <> '*' " 
cQuery += " 	ORDER BY JA7.JA7_CODCUR "
cQuery := ChangeQuery(cQuery)
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRY",.F.,.F.)
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPara cada curso, monta Super-Query dinamica, contendo as notas de cadaณ
//|disciplina, ordenando pela JA8_ORDDES, para alunos que:               ณ
//ณ1* Nao foram desclassificados na opcao ou desclassificacao GERAL,     ณ
//ณ2* Tiveram pontuacao final acima de 1.                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While QRY->(!Eof())
	IncProc(STR0038)        
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColeta o Cod da disciplina e sua sequencia de desempateณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	aOrdem := A160OrdDes(QRY->CODCUR)	
	
	cQuery := "SELECT DISTINCT JAV.JAV_CODCAN CODCAN, JAV.JAV_PONTUA PONTUA "
	For nI := 1 to len(aOrdem)
	   	cQuery += " , (SELECT DISTINCT JB4.JB4_PONTUA PONTDIS FROM " + retsqlname('JB4') + " JB4, " + retsqlname('JA8') + " JA8 " 
	   	cQuery += " WHERE JB4.JB4_FILIAL = '" + xFilial('JB4') + "'"
	   	cQuery += " 	AND JA8.JA8_FILIAL = '" + xFilial('JA8') + "'"
   	   	cQuery += " 	AND JB4.JB4_CODCAN = JAV.JAV_CODCAN "
   	   	cQuery += " 	AND JB4.JB4_PROCES = JAV.JAV_CODPRO "
   	   	cQuery += " 	AND JB4.JB4_FASE   = JAV.JAV_CODFAS "  	  	   	
   		cQuery += " 	AND JB4.JB4_CODCUR = JAV.JAV_CODCUR "
	  	cQuery += "     AND JB4.JB4_CODDIS = JA8.JA8_CODDIS "
		cQuery += " 	AND JA8.JA8_CODIGO = JB4.JB4_PROCES "
		cQuery += " 	AND JA8.JA8_FASE   = JB4.JB4_FASE "
	   	cQuery += " 	AND JA8.JA8_CODDIS = '" + aOrdem[nI,2] + "'"
	   	cQuery += "     AND JA8.JA8_ORDDES = '" + aOrdem[nI,3] + "'"
		cQuery += "	   	AND JA8.JA8_CRIDES = '1' "
        cQuery += " 	AND JA8.D_E_L_E_T_ <> '*' "
        cQuery += " 	AND JB4.D_E_L_E_T_ <> '*' )" 
        cQuery += " PONT" + alltrim(aOrdem[nI,3])  //Alias da sub-select
	Next nI	
    cQuery += " , JA1.JA1_DTNASC DTNASC " 
	cQuery += iif(lTemDiss," , JAA.JAA_NOTA NOTA_AVADISER","")
	cQuery += " FROM  " + retsqlname('JAV') + " JAV, "
	cQuery += retsqlname('JA1') + " JA1, " 
	cQuery += retsqlname('JAX') + " JAX"
	cQuery += Iif(lTemDiss, "," + retsqlname('JAA') + " JAA " , "")
	cQuery += " WHERE   JAV.JAV_FILIAL = '" + xFilial('JAV') + "'"
	cQuery += " 	AND JA1.JA1_FILIAL = '" + xFilial('JA1') + "'"
	cQuery += "     AND JAX.JAX_FILIAL = '" + xFilial('JAX') + "'"  
	cQuery += " 	AND JAV.JAV_PONTUA > 0  "
	cQuery += " 	AND JAV.JAV_CODPRO = '" + cCodPro + "'"
	cQuery += " 	AND JAV.JAV_CODFAS = '" + cCodFas + "'"  
	cQuery += " 	AND JAV.JAV_CODCUR = '" + QRY->CODCUR + "'"
    cQuery += "     AND JAV.JAV_DTFASE = '" + dtos(dData) + "' "
	if lAgenda
	     cQuery += "    AND JAV.JAV_HIFASE = '" + cHoraI + "' " 
	     cQuery += "    AND JAV.JAV_HFFASE = '" + cHoraF + "' " 
	endif 
	If lConIns
		cQuery += " AND JAV.JAV_CODCAN BETWEEN '" + cInscDe + "' AND '" + cInscAt + "' " 
	endif
	cQuery += " 	AND JA1.JA1_CODINS = JAV.JAV_CODCAN "
	cQuery += "     AND JAX.JAX_CODCAN = JA1.JA1_CODINS "
	cQuery += "     AND JAX.JAX_ITEM = '" + cCodOpc + "'"                   //Somente opcao marcada na wizard 
	cQuery += "     AND JAX.JAX_CODCUR = JAV.JAV_CODCUR "	
	if !lForca
		cQuery += " 	AND JAX.JAX_STATUS NOT IN ('02','07','11') "  			   	//Opcoes desclassificadas
		cQuery += "     AND JA1.JA1_STATUS NOT IN ('01','05','06','10','11')"   	//Alunos desclassificados e aprovados.
	else
		cQuery += " 	AND JAX.JAX_STATUS NOT IN ('07','11') "  			   		 //Opcoes desclassificadas
		cQuery += "     AND JA1.JA1_STATUS NOT IN ('05','06','10','11') "  	 		 //Alunos desclassificados
	endif		
	if lTemDiss
		cQuery += " 	AND JAA.JAA_FILIAL = '" + xFilial('JAA') + "'"
		cQuery += " 	AND JAA.JAA_CODCAN = JAV.JAV_CODCAN "
		cQuery += " 	AND JAA.JAA_CODIGO = JAV.JAV_CODPRO "
		cQuery += " 	AND JAA.JAA_FASE   = JAV.JAV_CODFAS "
		cQuery += " 	AND JAA.D_E_L_E_T_ <> '*' "
	endif
	cQuery += " 	AND JAV.D_E_L_E_T_ <> '*' "
	cQuery += " 	AND JA1.D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY JAV.JAV_PONTUA DESC " 
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta a clausula ORDER BY , conforme os criterios de desempate                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nI  := 1 to len(aDesemp)
		Do Case
			Case aDesemp[nI]  == '1' .or. aDesemp[nI]  == '4'
				//::Pontuacao Minima Disciplina ou Pontuacao das Disciplinas
				if !lUso
					For nI := 1 to len(aOrdem)
						cQuery += " , PONT" + alltrim(aOrdem[nI,3]) + " DESC "
					next Ni
				endif
				lUso := .T. 
				
			Case aDesemp[nI]  == '2'
			    //::Data Nascimento
	            cQuery += " , JA1.JA1_DTNASC ASC " 
			    
			Case aDesemp[nI]  == '3'
				//::Numero Inscricao    
				cQuery += " , JAV.JAV_CODCAN ASC "
					
			Case aDesemp[nI]  == '5'
			    //::Avaliacao Subjetiva
		        if lTemDiss
		        	cQuery += " , JAA.JAA_NOTA DESC "    
		        endif
		               
		EndCase		
	Next nI
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TCQ",.F.,.F.)                       
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPega o proximo numero da JAV_POSICAณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if !lForca
		cQuery := "SELECT MAX(JAV.JAV_POSICA) ULTIMO FROM " + retsqlname('JAV') + " JAV "
		cQuery += " WHERE JAV.JAV_FILIAL = '" + xFilial('JAV') + "'"
		cQuery += " AND JAV.JAV_CODPRO = '" + cCodPro + "'"
		cQuery += " AND JAV.JAV_CODFAS = '" + cCodFas + "'"
		cQuery += " AND JAV.JAV_CODCUR = '" + QRY->CODCUR + "'"
		cQuery += " AND JAV.D_E_L_E_T_ <> '*' "
		cQuery := ChangeQuery(cQuery)
		iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQL",.F.,.F.) 
		nPos := SQL->ULTIMO
		iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
	else
		nPos := 0
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava os candidatos no Array aClassis, para eventual customizacaoณ
	//ณda ordem de desempate via ponto de entrada AC160DES              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aClassis := {}
	While TCQ->(!Eof())
		aAdd(aClassis,TCQ->CODCAN)
		TCQ->(dbSkip())		
	EndDo
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)    

    //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPonto de Entrada para customizacao do criterio de desempateณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If ExistBlock("AC160DES")
		aAreaPe  := getArea()
		aClassis :=	ExecBlock("AC160DES",.F.,.F.,{aClassis,QRY->CODCUR,cCodPro,cCodFas,cCodCha,cCodOpc})
	    RestArea(aAreaPe)
	endif	                                                                   

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava a posicao no JAV_POSICA para cada candidato do array aClassis ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    If cCodCha == '001' .Or. lForca
	  	dbSelectArea('JAV')
		JAV->(dbSetOrder(1))
		For nI := 1 to len(aClassis)
			if JAV->(dbSeek(xFilial('JAV')+aClassis[nI]+ PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) +PADR(cCodFas, TamSx3("JA8_FASE")[1])+QRY->CODCUR))
				nPos ++
				RecLock('JAV',.F.)
				JAV->JAV_POSICA := nPos
				JAV->(msUnlock())      
				A160CHAM(aClassis[nI],QRY->CODCUR)
			endif 
			IncProc(STR0040) //"Realizando Ordenacao por curso dos candidatos aprovados ... "
		Next nI
	 Endif
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณProximo cursoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	QRY->(dbSkip())
	lUso := .F.
	IncProc(STR0040) //"Realizando Ordena็ใo por curso dos candidatos aprovados ... "
EndDo
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGrava 0 para os candidatos nao aprovados ou que nao pontuaram no PSณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT JAV.JAV_CODCAN CODCAN, JAV.JAV_CODCUR CODCUR FROM " + retsqlname('JAV') + " JAV "
cQuery += " WHERE JAV.JAV_FILIAL = '" + xFilial('JAV') + "'"
cQuery += " 	AND JAV.JAV_CODPRO = '" + cCodPro + "'"
cQuery += " 	AND JAV.JAV_CODFAS = '" + cCodFas + "'"
cQuery += "     AND JAV.JAV_DTFASE = '" + dtos(dData) + "' "
if lAgenda
     cQuery += "    AND JAV.JAV_HIFASE = '" + cHoraI + "' " 
     cQuery += "    AND JAV.JAV_HFFASE = '" + cHoraF + "' " 
endif
If lConIns
	cQuery += " AND JAV.JAV_CODCAN BETWEEN '" + cInscDe + "' AND '" + cInscAt + "' " 
endif
cQuery += " AND JAV.JAV_PONTUA <= 0 "
cQuery += " AND JAV.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TCQ",.F.,.F.) 
TCQ->(dbGoTop())
While TCQ->(!Eof())
	if JAV->(dbSeek(xFilial('JAV')+TCQ->CODCAN+PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) + PADR(cCodFas, TamSx3("JA8_FASE")[1])+TCQ->CODCUR))
		RecLock('JAV',.F.)
		JAV->JAV_POSICA := 0
		JAV->(msUnlock())
		A160CHAM(TCQ->CODCAN,TCQ->CODCUR)
	endif
	TCQ->(dbSkip())
	IncProc(STR0040) //"Realizando Ordena็ใo por curso dos candidatos aprovados ... "
EndDo

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160Class บAutor  ณCesar A. Bianchi    บ Data ณ  21/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDefine as situacoes finais dos candidatos apos a ordenacao eบฑฑ
ฑฑบ          ณdesempate dos candidatos que participaram do PS             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160Class()
Local cQuery  := ""			//Para uso na elaboracao de areas temporarias
Local nVagCur := 0			//Controla a quantidade de vagas disponiveis do curso	
Local nQtdLst := 0			//Controla a quantidade de candidatos que ficaram em lista de espera
Local nI	  := 0          //Controle do laco For/Next
Local nTotCan := 0 			//Total de candidatos a serem processados

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine o tamanho da regua de processamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JAV') + " JAV, " + retsqlname('JAX') + " JAX "
cQuery += " WHERE JAV.JAV_FILIAL = '" + xFilial('JAV') + "' " 
cQuery += " 	AND JAX.JAX_FILIAL = '" + xFilial('JAX') + "' " 
cQuery += "		AND JAV.JAV_CODPRO = '" + cCodPro + "' " 
cQuery += " 	AND JAV.JAV_CODFAS = '" + cCodFas + "' " 
cQuery += " 	AND JAV.JAV_CODCUR = JAX.JAX_CODCUR " 
cQuery += " 	AND JAV.JAV_CODCAN = JAX.JAX_CODCAN " 
If lConIns
	cQuery += " AND JAV.JAV_CODCAN BETWEEN '" + cInscDe + "' AND '" + cInscAt + "' " 
endif
cQuery += " 	AND JAX.JAX_ITEM = '" + cCodOpc + "' " 
cQuery += " 	AND JAX.D_E_L_E_T_ <> '*' " 
cQuery += " 	AND JAV.D_E_L_E_T_ <> '*' " 
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRY",.F.,.F.)
ProcRegua(QRY->TOTAL * 2)
nTotCan := QRY->TOTAL
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona todos os cursos disponiveis no processo seletivoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT JA7.JA7_CODCUR CODCUR, JA7.JA7_NUMVAG NUMVAG, "	//Total de vagas OFERECIDAS no curso
cQuery += "(JA7.JA7_NUMVAG - JA7.JA7_VAGPRE) VAGAS, " 				//Total de vagas DISPONIVEIS no curso
cQuery += "((JA7.JA7_PERC * JA7.JA7_NUMVAG) / 100) ESPERA "   		//Total de alunos em lista de espera
cQuery += " FROM " + retsqlname('JA7') + " JA7 " 
cQuery += " WHERE JA7.JA7_FILIAL = '" + xFilial('JA7') + "' " 
cQuery += " 	AND JA7.JA7_CODIGO = '" + cCodPro + "' " 
cQuery += " 	AND JA7.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRY",.F.,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPara cada curso disponivel, altera o status dos candidatos que o concorreramณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While QRY->(!Eof())
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColeta o total de vagas do cursoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nVagCur := iif(!lForca,IIf(QRY->VAGAS < nTotCan,QRY->VAGAS,nTotCan),IIf(QRY->NUMVAG < nTotCan,QRY->NUMVAG,nTotCan) )

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColeta o total de candidatos para lista esperaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    nQtdLst := QRY->ESPERA 
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSeleciona os candidatos no curso/opcao com pontuacao superior a 0ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := "SELECT JAV.JAV_CODCAN CODCAN, JA1.JA1_TIPO TIPO FROM " 
	cQuery += retsqlname('JAV') + " JAV, " + retsqlname('JAX')+ " JAX, " + retsqlname('JA1') + " JA1 "
	cQuery += " WHERE JAV.JAV_FILIAL = '" + xFilial('JAV') + "' "
	cQuery += " 	AND JAX.JAX_FILIAL = '" + xFilial('JAX') + "' "
	cQuery += " 	AND JA1.JA1_FILIAL = '" + xFilial('JA1') + "' " 
	cQuery += "     AND JAX.JAX_ITEM = '" + cCodOpc + "' "          		//Somente opcao marcada na wizard
	cQuery += "  	AND JAX.JAX_CODCAN = JAV.JAV_CODCAN " 
	cQuery += " 	AND JAX.JAX_CODCUR = JAV.JAV_CODCUR " 
	cQuery += " 	AND JAV.JAV_CODPRO = '" + cCodPro + "' " 
	cQuery += " 	AND JAV.JAV_CODFAS = '" + cCodFas + "' " 
	cQuery += " 	AND JAV.JAV_CODCUR = '" + QRY->CODCUR + "' "
	cQuery += " 	AND JAV.JAV_PONTUA > 0 " 
    cQuery += "     AND JAV.JAV_DTFASE = '" + dtos(dData) + "' "
	if lAgenda
	     cQuery += "    AND JAV.JAV_HIFASE = '" + cHoraI + "' " 
	     cQuery += "    AND JAV.JAV_HFFASE = '" + cHoraF + "' " 
	endif
	If lConIns
		cQuery += " AND JAV.JAV_CODCAN BETWEEN '" + cInscDe + "' AND '" + cInscAt + "' " 
	endif	
	cQuery += " 	AND JA1.JA1_CODINS = JAV.JAV_CODCAN " 
	if !lForca
		cQuery += " 	AND JAX.JAX_STATUS NOT IN ('07','11') "  			   	 //Opcoes desclassificadas
		cQuery += "     AND JA1.JA1_STATUS NOT IN ('01','02','05','06','10','11')"   //Alunos desclassificados e aprovados.
	else
		cQuery += " 	AND JAX.JAX_STATUS NOT IN ('07','11') "  			   		 //Opcoes desclassificadas
		cQuery += "     AND JA1.JA1_STATUS NOT IN ('02','05','06','10','11') "  	 		 //Alunos desclassificados
	endif
	cQuery += " 	AND JAV.D_E_L_E_T_ <> '*' " 
	cQuery += " 	AND JAX.D_E_L_E_T_ <> '*' " 
	cQuery += " 	AND JA1.D_E_L_E_T_ <> '*' " 
	cQuery += " 	ORDER BY JAV.JAV_POSICA ASC " 
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TCQ",.F.,.F.)	
	 

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza o status dos candidatos aprovadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	If TCQ->(!Eof())	
		For nI := 1 to nVagCur
			IncProc(STR0042) //"Atualizando a situacao final do candidato ... "
			if alltrim(TCQ->TIPO) == '2'
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณSe candidato for do tipo "Normal"   ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				A160STATUS(.T.,TCQ->CODCAN,cCodPro,cCodFas,'01',QRY->CODCUR,'01',.F.) 
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณControla o monitor de comunicacoes, gravando a JAV_STATUSณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				A160STACOM(TCQ->CODCAN,QRY->CODCUR,"01")
				
			elseif alltrim(TCQ->TIPO) == '1'
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณSe candidato for do tipo "Treineiro"   ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				A160STATUS(.T.,TCQ->CODCAN,cCodPro,cCodFas,'07',QRY->CODCUR,'07',.T.)
				nI--	
			endif 
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAjusta a chamada na JAVณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			A160CHAM(TCQ->CODCAN,QRY->CODCUR)	
			TCQ->(dbSkip())
			IncProc(STR0042)
		Next nI
	EndIf

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza o status dos candidatos em lista de espera ณ
	//|::So existe lista de espera se a fase for a ultima::ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if A160Fase()  .and. TCQ->(!Eof())
		For nI := 1 to nQtdLst
			IncProc(STR0042) //"Atualizando a situa็ใo final do candidato ... "	
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAjusta JA1 e JAXณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู				
			if alltrim(TCQ->TIPO) == '2'	                                   
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณSe candidato for do tipo "Normal"   ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				A160STATUS(.T.,TCQ->CODCAN,cCodPro,cCodFas,'09',QRY->CODCUR,'09',.F.)
			else
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณSe candidato for do tipo "Treineiro"   ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				A160STATUS(.T.,TCQ->CODCAN,cCodPro,cCodFas,'02',QRY->CODCUR,'02',.T.)	
			endif
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAjusta a chamada na JAVณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			A160CHAM(TCQ->CODCAN,QRY->CODCUR)
			TCQ->(dbSkip())
		Next nI
    endif
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza o status dos demais candidatos como nao-aprovadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	While TCQ->(!Eof())
		IncProc(STR0042) //"Atualizando a situa็ใo final do candidato ... "
		A160STATUS(.T.,TCQ->CODCAN,cCodPro,cCodFas,'02',QRY->CODCUR,'02',.F.)	
		TCQ->(dbSkip())
		IncProc(STR0042)
	EndDo                                        
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFecha area e parte para o proximo cursoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	QRY->(dbSkip())
	
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFecha area QRYณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil) 

Return                                       
           
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA16ProxF  บAutor  ณCesar A. Bianchi    บ Data ณ  22/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณHabilita os candidatos aprovados no processo seletivo para aบฑฑ
ฑฑบ          ณa proxima fase. Replica os itens da JAV do candidato para a บฑฑ
ฑฑบ          ณproxima fase, limpando POSICA, PONTUA, POSIPR, CODGAB.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObs.      ณEsta rotina mantera os campos de alocacao em branco, para seบฑฑ
ฑฑบ          ณrem alimentados por uma rotina auxiliar, pois podem existir บฑฑ
ฑฑบ          ณmultiplos horarios para as fases seguintes, exigindo a interบฑฑ
ฑฑบ          ณvencao do usuario.                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160ProxF()
Local cQuery  := ""					//Para uso na elaboracao de areas temporarias
Local cProFas := ""                 //Codigo da proxima fase do processo seletivo

if !A160Fase() 

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSeleciona os candidatos a transportar para a proxima faseณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := "SELECT JAV.JAV_FILIAL, JAV.JAV_CODCAN, JAV.JAV_CODPRO, JAV.JAV_CODCUR, "
	cQuery += "	(SELECT COUNT(*) FROM " + retsqlname('JAV') + " CON 
	cQuery += " 	WHERE JAV.JAV_FILIAL = '" + xFilial('JAV') + "' "
	cQuery += " 		AND CON.JAV_CODPRO = '" + cCodPro + "' " 
	cQuery += " 		AND CON.JAV_CODFAS = '" + cCodFas + "' " 
	cQuery += "			AND CON.JAV_POSICA > 0 " 
	cQuery += " 		AND CON.JAV_PONTUA > 0 " 
	cQuery += " 		AND CON.D_E_L_E_T_ <> '*' ) REGUA FROM "
	cQuery += retsqlname('JAV') + " JAV "
	cQuery += " WHERE JAV.JAV_FILIAL = '" + xFilial('JAV') + "' "
	cQuery += " 	AND JAV.JAV_CODPRO = '" + cCodPro + "' " 
	cQuery += " 	AND JAV.JAV_CODFAS = '" + cCodFas + "' "
	cQuery += " 	AND JAV.JAV_CHAMAD = '" + cCodCha + "' " 
	cQuery += "		AND JAV.JAV_POSICA > 0 " 
	cQuery += " 	AND JAV.JAV_PONTUA > 0 " 
    cQuery += "		AND JAV.JAV_DTFASE = '" + dtos(dData) + "' "
	if lAgenda
	     cQuery += "AND JAV.JAV_HIFASE = '" + cHoraI + "' " 
	     cQuery += "AND JAV.JAV_HFFASE = '" + cHoraF + "' " 	
	endif
	If lConIns
		cQuery += " AND JAV.JAV_CODCAN BETWEEN '" + cInscDe + "' AND '" + cInscAt + "' " 
	endif
	cQuery += " 	AND JAV.D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TCQ",.F.,.F.)	

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta a regua de processamentoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ProcRegua(TCQ->REGUA)	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณObtem qual a proxima fase do PSณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
	cProFas := soma1(cCodFas)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria a nova JAV do candidato, na proxima faseณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea('JAV')
	While TCQ->(!Eof())
		IncProc(STR0043)
		RecLock('JAV',.T.)
		JAV->JAV_FILIAL := TCQ->JAV_FILIAL
		JAV->JAV_CODCAN := TCQ->JAV_CODCAN
		JAV->JAV_CODPRO := TCQ->JAV_CODPRO
		JAV->JAV_CODFAS := cProFas
		JAV->JAV_CODCUR := TCQ->JAV_CODCUR
		JAV->(msUnlock())
		TCQ->(dbSkip())
	EndDo	
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
endif
   
Return
  
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160MatAutบAutor  ณCesar A. Bianchi    บ Data ณ  22/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a matricula automatica dos candidatos aprovados     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObs.      ณA partir do re-desenvolvimento da ACAA160, a geracao de tituบฑฑ
ฑฑบ          ณlos de matricula esta associado ao campo JAR_COBMAT do cursoบฑฑ
ฑฑบ          ณvigente, e nao mais ao campo JA6_GERTIT, por questoes de in-บฑฑ
ฑฑบ          ณconssistencias encontradas em PS que possuiam cursos vigenteบฑฑ
ฑฑบ          ณque cobravam matricula e outros que nao cobravam.           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160MatAut()
Local cQuery 		:= ""							   	//Para uso na elaboracao de areas temporarias
Local cNatureza   	:= GetNewPar("MV_ACNATMT","MAT")  	//Natureza do titulo de matricula a ser gerado
Local lMatAut       := .T.                            	//Flag para controlar se realiza ou nao a matricula automatica.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se o processo seletivo realiza matricula automaticaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lMatAut := iif(Posicione('JA6',1,xFilial('JA6')+cCodPro,"JA6_MATAUT") $ "1",.T.,.F.)
                      
If lMatAut
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta a regua de processamentoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := "SELECT SUM(JA7.JA7_VAGLIV) REGUA FROM " + retsqlname('JA7') + " JA7 "
	cQuery += " WHERE JA7.JA7_FILIAL = '" + xFilial('JA7') + "'"
	cQuery += " 	AND JA7.JA7_CODIGO = '" + cCodPro + "'" 
	cQuery += " 	AND JA7.D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRY",.F.,.F.)
	ProcRegua(QRY->REGUA)	
	incproc(STR0044) //"Realizando a pr้-matricula dos aprovados ... "
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
			
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSeleciona os cursos que compoe o PSณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := "SELECT DISTINCT JA7.JA7_CODCUR CODCUR, JA7.JA7_NUMVAG NUMVAG, JA7.R_E_C_N_O_ REC FROM " 
	cQuery += retsqlname('JA7') + " JA7 "
	cQuery += " WHERE JA7.JA7_FILIAL = '" + xFilial('JA7') + "'"
	cQuery += " 	AND JA7.JA7_CODIGO = '" + cCodPro + "'" 
	cQuery += " 	AND JA7.D_E_L_E_T_ <> '*' "
	cQuery += " 	ORDER BY JA7.JA7_CODCUR ASC "
	cQuery := ChangeQuery(cQuery)
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRY",.F.,.F.)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPara cada curso, matricula os candidatos aprovadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	While QRY->(!Eof())

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSeleciona todos os alunos aprovados no cursoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                                              
		cQuery := "SELECT JAV.JAV_CODCAN CODCAN, JAV.JAV_CODCUR CODCUR, JAR.JAR_COBMAT COBMAT FROM " 
		cQuery += retsqlname('JAV') + " JAV, " 
		cQuery += retsqlname('JA1') + " JA1, " 
		cQuery += retsqlname('JAX') + " JAX, " 
		cQuery += retsqlname('JAR') + " JAR, "
		cQuery += retsqlname('JA6') + " JA6, "
		cQuery += " WHERE JAV.JAV_FILIAL = '" + xFilial('JAV')   + "'"
		cQuery += " 	AND JA1.JA1_FILIAL = '" + xFilial('JA1') + "'" 
		cQuery += " 	AND JAX.JAX_FILIAL = '" + xFilial('JAX') + "'"
		cQuery += " 	AND JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
		cQuery += " 	AND JA6.JA6_FILIAL = '" + xFilial('JA6') + "'"
		cQuery += " 	AND JAV.JAV_CODCAN = JA1.JA1_CODINS " 
		cQuery += "  	AND JAV.JAV_POSICA > 0 "        
		cQuery += "		AND JAV.JAV_CODPRO = '" + cCodPro + "'"
		cQuery += " 	AND JAV.JAV_CODCUR = '" + QRY->CODCUR + "'"
	    cQuery += "     AND JAV.JAV_DTFASE = '" + dtos(dData) + "' "
	    cQuery += " 	AND JAV.JAV_CHAMAD = '" + cCodCha + "'"
		if lAgenda
		     cQuery += "    AND JAV.JAV_HIFASE = '" + cHoraI + "' " 
		     cQuery += "    AND JAV.JAV_HFFASE = '" + cHoraF + "' " 	
		endif
		If lConIns
			cQuery += " AND JAV.JAV_CODCAN BETWEEN '" + cInscDe + "' AND '" + cInscAt + "' " 
		endif
		cQuery += " 	AND JA1.JA1_STATUS = '01' "
		cQuery += " 	AND JA1.JA1_TIPO = '2' "  
		cQuery += " 	AND JAX.JAX_CODCAN = JAV.JAV_CODCAN " 
		cQuery += " 	AND JAX.JAX_CODCUR = JAV.JAV_CODCUR " 
		cQuery += " 	AND JAX.JAX_ITEM = '" + cCodOpc + "' " 
		cQuery += " 	AND JA6.JA6_CODIGO = JAV.JAV_CODPRO "            
		cQuery += " 	AND JAR.JAR_ANOLET = JA6.JA6_ANOLET "
		cQuery += " 	AND JAR.JAR_PERIOD = JA6.JA6_PERLET "
		cQuery += " 	AND JAR.JAR_CODCUR = JAV.JAV_CODCUR "
		cQuery += " 	AND JA1.D_E_L_E_T_ <> '*' "
		cQuery += " 	AND JAV.D_E_L_E_T_ <> '*' "
		cQuery += " 	AND JAX.D_E_L_E_T_ <> '*' "
		cQuery += " 	AND JAR.D_E_L_E_T_ <> '*' "
		cQuery += " 	AND JA6.D_E_L_E_T_ <> '*' "
		cQuery += " ORDER BY JAV.JAV_CODCUR, JAV.JAV_POSICA " 
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TCQ",.F.,.F.)     
	   
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPara cada aluno aprovado, executa a funcao de matricula da ACAA490ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		While TCQ->(!Eof())
			incproc(STR0044)   //"Realizando a pr้-matricula dos aprovados ... "
			if A490AluProv(cArquivo, TCQ->CODCUR, cNatureza, cCodFas, dData, Val(TCQ->COBMAT),1,cCodPro,TCQ->CODCAN)		    
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณSubtrai uma unidade de vagas livres da JA7ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				dbSelectArea('JA7')
				JA7->(dbGoTo(QRY->REC))
				RecLock('JA7',.F.)
				JA7->JA7_VAGLIV --
				JA7->JA7_VAGPRE ++ 
				JA7->(msUnlock()) 				
			endif
			TCQ->(dbSkip())
		EndDo
			
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณProximo Cursoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil) 
		QRY->(dbSkip())
	EndDo
endif	    

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160ClaGerบAutor  ณCesar A. Bianchi    บ Data ณ  25/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a classificacao geral dos candidatos no PS. Somente บฑฑ
ฑฑบ          ณpara ambientes que possuam a UPDGE35 aplicada.              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservac. ณEsta rotina so tera coerencia se todos os cursos do PS possuบฑฑ
ฑฑบ          ณirem a mesma ordem e criterios de desempate. Caso negativo, บฑฑ
ฑฑบ          ณa mesma alimentara JAV_POSIPR incorretamente. Esta rotina soบฑฑ
ฑฑบ          ณmente sera executada se for a PRIMEIRA CHAMADA e OPCAO, paraบฑฑ
ฑฑบ          ณevitar alimentacoes indevidas na JAV_POSIPR em caso de re-  บฑฑ
ฑฑบ          ณcalculos de chamadas posteriores.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160ClaGer()
Local lUso		 := .F.                             //Controle da query dinanimica p/ nao repetir sentencas em ORDER BY
Local nPos		 := 0                               //Variavel auxiliar para gravacao do JAV_POSIPR
Local nI		 := 0                               //Controle do laco For/Next
Local cQuery  	 := ""								//Para uso na elaboracao de areas temporarias
Local lTemDiss	 := A160Diss()                      //Flag que controla se o PS teve questoes dissertativas
Local aDesemp    := A160Crit()						//Array com os criterios de desempate do PS/Fase/Data/Hora
Local lPriCha	 := A160PriCha()                    //Flag que controla se esta eh a primeira fase deste PS
Local aOrdem     := {}                              //Array que armazenara os Candidatos ja desempatados.

If lClaGer .and. lPriCha
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta a regua de Processamentoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JAV') + " JAV " 
	cQuery += " WHERE JAV.JAV_FILIAL = '" + xFilial('JAV') + "'"
	cQuery += " 	AND JAV.JAV_CODPRO = '" + cCodPro + "'"
	cQuery += " 	AND JAV.JAV_CODFAS = '" + cCodFas + "'"
	cQuery += " 	AND JAV.D_E_L_E_T_ <> '*' " 
	cQuery := ChangeQuery(cQuery)
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRY",.F.,.F.)
	ProcRegua(QRY->TOTAL)	
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColeta o Cod. Disciplina e a sua ordem de desempate de um curso qualquer deste PSณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	Incproc(STR0020) //"Classifica็ใo Geral: Realizando desempate ..."	
	aOrdem := A160OrdDes()
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta Super-Query dinamica, contendo as notas de cada disciplina,     ณ
	//|ordenando pela JA8_ORDDES, para alunos que:                           ณ 
	//ณ1* Nao foram desclassificados na opcao ou desclassificacao GERAL,     ณ
	//ณ2* Tiveram pontuacao final acima de 1.                                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := "SELECT DISTINCT JAV.JAV_CODCAN CODCAN, JAV.JAV_PONTUA PONTUA "
	For nI := 1 to len(aOrdem)
	   	cQuery += " , (SELECT DISTINCT JB4.JB4_PONTUA PONTDIS FROM " + retsqlname('JB4') + " JB4, " + retsqlname('JA8') + " JA8 " 
	   	cQuery += " WHERE JB4.JB4_FILIAL = '" + xFilial('JB4') + "'"
	   	cQuery += " 	AND JA8.JA8_FILIAL = '" + xFilial('JA8') + "'"
   	   	cQuery += " 	AND JB4.JB4_CODCAN = JAV.JAV_CODCAN "
   	   	cQuery += " 	AND JB4.JB4_PROCES = JAV.JAV_CODPRO "
   	   	cQuery += " 	AND JB4.JB4_FASE   = JAV.JAV_CODFAS "  	  	   	
   		cQuery += " 	AND JB4.JB4_CODCUR = JAV.JAV_CODCUR "
	  	cQuery += "     AND JB4.JB4_CODDIS = JA8.JA8_CODDIS "
		cQuery += " 	AND JA8.JA8_CODIGO = JB4.JB4_PROCES "
		cQuery += " 	AND JA8.JA8_FASE   = JB4.JB4_FASE "
	   	cQuery += " 	AND JA8.JA8_CODDIS = '" + aOrdem[nI,2] + "'"
	   	cQuery += "     AND JA8.JA8_ORDDES = '" + aOrdem[nI,3] + "'"
		cQuery += "	   	AND JA8.JA8_CRIDES = '1' "
        cQuery += " 	AND JA8.D_E_L_E_T_ <> '*' "
        cQuery += " 	AND JB4.D_E_L_E_T_ <> '*' )" 
        cQuery += " PONT" + alltrim(aOrdem[nI,3])  //Alias da sub-select
	Next nI	
    cQuery += " , JA1.JA1_DTNASC DTNASC " 
	cQuery += iif(lTemDiss," , JAA.JAA_NOTA NOTA_AVADISER","")
	cQuery += " FROM  " += retsqlname('JAV') + " JAV, "
	cQuery += retsqlname('JA1') + " JA1, " 
	cQuery += retsqlname('JAX') + " JAX"
	cQuery += Iif(lTemDiss, "," + retsqlname('JAA') + " JAA " , "")
	cQuery += " WHERE   JAV.JAV_FILIAL = '" + xFilial('JAV') + "'"
	cQuery += " 	AND JA1.JA1_FILIAL = '" + xFilial('JA1') + "'"
	cQuery += "     AND JAX.JAX_FILIAL = '" + xFilial('JAX') + "'"  
	cQuery += " 	AND JAV.JAV_PONTUA > 0  "
	cQuery += " 	AND JAV.JAV_CODPRO = '" + cCodPro + "'"
	cQuery += " 	AND JAV.JAV_CODFAS = '" + cCodFas + "'" 
    cQuery += "     AND JAV.JAV_DTFASE = '" + dtos(dData) + "' "
	if lAgenda
	     cQuery += "    AND JAV.JAV_HIFASE = '" + cHoraI + "' " 
	     cQuery += "    AND JAV.JAV_HFFASE = '" + cHoraF + "' " 
	endif 
	If lConIns
		cQuery += " AND JAV.JAV_CODCAN BETWEEN '" + cInscDe + "' AND '" + cInscAt + "' " 
	endif
	cQuery += " 	AND JA1.JA1_CODINS = JAV.JAV_CODCAN "
	cQuery += "     AND JAX.JAX_CODCAN = JA1.JA1_CODINS "
	cQuery += "     AND JAX.JAX_ITEM = '" + cCodOpc + "'"                   		//Somente opcao marcada na wizard 
	cQuery += "     AND JAX.JAX_CODCUR = JAV.JAV_CODCUR "
	if !lForca
		cQuery += " 	AND JAX.JAX_STATUS NOT IN ('02','07','11') "  				//Opcoes desclassificadas
		cQuery += "     AND JA1.JA1_STATUS NOT IN ('02','05','06','10','11')"   	//Alunos desclassificados e aprovados.
	else
		cQuery += " 	AND JAX.JAX_STATUS NOT IN ('07','11') "  			   		//Opcoes desclassificadas
		cQuery += "     AND JA1.JA1_STATUS NOT IN ('05','06','10','11') "  	 		//Alunos desclassificados
	endif
	if lTemDiss
		cQuery += " 	AND JAA.JAA_FILIAL = '" + xFilial('JAA') + "'"
		cQuery += " 	AND JAA.JAA_CODCAN = JAV.JAV_CODCAN "
		cQuery += " 	AND JAA.JAA_CODIGO = JAV.JAV_CODPRO "
		cQuery += " 	AND JAA.JAA_FASE   = JAV.JAV_CODFAS "
		cQuery += " 	AND JAA.D_E_L_E_T_ <> '*' "
	endif
	cQuery += " 	AND JAV.D_E_L_E_T_ <> '*' "
	cQuery += " 	AND JA1.D_E_L_E_T_ <> '*' "
	cQuery += " 	AND JAX.D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY JAV.JAV_PONTUA DESC " 
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta a clausula ORDER BY , conforme os criterios de desempate                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nI  := 1 to len(aDesemp)
		Do Case
			Case aDesemp[nI]  == '1' .or. aDesemp[nI]  == '4'
				//::Pontuacao Minima Disciplina ou Pontuacao das Disciplinas
				if !lUso
					For nI := 1 to len(aOrdem)
						cQuery += " , PONT" + alltrim(aOrdem[nI,3]) + " DESC "
					next Ni
				endif
				lUso := .T. 
				
			Case aDesemp[nI]  == '2'
			    //::Data Nascimento
	            cQuery += " , JA1.JA1_DTNASC ASC " 
			    
			Case aDesemp[nI]  == '3'
				//::Numero Inscricao    
				cQuery += " , JAV.JAV_CODCAN ASC "
					
			Case aDesemp[nI]  == '5'
			    //::Avaliacao Subjetiva
		        if lTemDiss
		        	cQuery += " , JAA.JAA_NOTA DESC "    
		        endif
		               
		EndCase		
	Next nI
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TCQ",.F.,.F.) 
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPega o proximo numero da JAV_POSIPRณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if !lForca
		cQuery := "SELECT MAX(JAV.JAV_POSIPR) ULTIMO FROM " + retsqlname('JAV') + " JAV " 
		cQuery += " WHERE JAV.JAV_FILIAL = '" + xFilial('JAV') + "'"
		cQuery += " AND JAV.JAV_CODPRO = '" + cCodPro + "'"
		cQuery += " AND JAV.JAV_CODFAS = '" + cCodFas + "'"
		cQuery += " AND JAV.D_E_L_E_T_ <> '*' " 
		cQuery := ChangeQuery(cQuery)
		iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRY",.F.,.F.)
		nPos := QRY->ULTIMO
		iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	else
		nPos := 0
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava a posicao no JAV_POSIPRณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea('JAV')
	JAV->(dbSetOrder(1))
	While TCQ->(!Eof())
	  	if JAV->(dbSeek(xFilial('JAV')+TCQ->CODCAN+ PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) +PADR(cCodFas, TamSx3("JA8_FASE")[1])))
	  	   	Incproc(STR0045) //"Realizando a Ordena็ใo geral dos candidatos ... "
	  	  	nPos ++			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณGrava a mesma Posicao geral em todas as op็๕es do candidatoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	  	  	While alltrim(JAV->JAV_CODCAN) == alltrim(TCQ->CODCAN)
	  	  		RecLock('JAV',.F.)
	  	  		JAV->JAV_POSIPR := nPos
	  	  		JAV->(msUnlock())
	  	  		JAV->(dbSkip())
	  	  	EndDo
	  	endif 
		TCQ->(dbSkip())
	EndDo
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava 0 para os candidatos nao aprovados ou que nao pontuaram no PSณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := "SELECT JAV.JAV_CODCAN CODCAN FROM " + retsqlname('JAV') + " JAV " 
	cQuery += " WHERE JAV.JAV_FILIAL = '" + xFilial('JAV') + "'"
	cQuery += " 	AND JAV.JAV_CODPRO = '" + cCodPro + "'"
	cQuery += " 	AND JAV.JAV_CODFAS = '" + cCodFas + "'"
	cQuery += " 	AND JAV.JAV_PONTUA <= 0 "
 	cQuery += "     AND JAV.JAV_DTFASE = '" + dtos(dData) + "' "
	if lAgenda
    	 cQuery += "    AND JAV.JAV_HIFASE = '" + cHoraI + "' " 
    	 cQuery += "    AND JAV.JAV_HFFASE = '" + cHoraF + "' " 	
	endif
	If lConIns
		cQuery += " AND JAV.JAV_CODCAN BETWEEN '" + cInscDe + "' AND '" + cInscAt + "' " 
	endif
	cQuery += " AND JAV.D_E_L_E_T_ <> '*' " 
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TCQ",.F.,.F.)
	TCQ->(dbGoTop())
	While TCQ->(!Eof())
	  	Incproc(STR0045) //"Realizando a Ordena็ใo geral dos candidatos ... "
		if JAV->(dbSeek(xFilial('JAV')+TCQ->CODCAN+ PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) + PADR(cCodFas, TamSx3("JA8_FASE")[1])))
	  		RecLock('JAV',.F.)
	  		JAV->JAV_POSIPR := 0
	  		JAV->(msUnlock())
	  	endif
		TCQ->(dbSkip())
	EndDo
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)

endif

Return
 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC160Crit บAutor  ณCesar A. Bianchi    บ Data ณ  25/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFUNCAO GENERICA que retorna os criterios de desempate do proบฑฑ
ฑฑบ          ณcesso seletivo.                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160Crit()
Local cQuery := ""			//Para uso na elaboracao de areas temporarias
Local aRet   := {}          //Array de retorno da funcao
                        
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta os criterios de desempate e armazena no array aDesemณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua(0)
IncProc(STR0038) //Incrementa regua (ainda nao possui tamanho definido)
cQuery := "SELECT JAI.JAI_CRIDE1 CRI1, JAI.JAI_CRIDE2 CRI2, JAI.JAI_CRIDE3 CRI3, JAI.JAI_CRIDE4 CRI4, JAI.JAI_CRIDE5 CRI5 "
cQuery += " FROM " + retsqlname('JAI') + " JAI "
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "' " 
cQuery += " AND JAI.JAI_CODIGO = '" + cCodPro + "' " 
cQuery += " AND JAI.JAI_FASE = '" + cCodFas + "' " 
cQuery += " AND JAI.JAI_DTNOR = '" + dtos(dData) + "' " 
if lAgenda
	cQuery += " AND JAI.JAI_HRNDE = '" + cHoraI + "' " 
	cQuery += " AND JAI.JAI_HRNATE = '"+ cHoraF + "' "    
endif
cQuery += " AND JAI.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQL",.F.,.F.)
If SQL->(!Eof())
  	//::Criterio Desempate 01
  	if !Empty(SQL->CRI1)
  	  	aAdd(aRet,alltrim(SQL->CRI1))
  	endif
  	//::Criterio Desempate 02
  	if !Empty(SQL->CRI2)
  	  	aAdd(aRet,alltrim(SQL->CRI2))
  	endif                            
  	//::Criterio Desempate 03
  	if !Empty(SQL->CRI3)
  	  	aAdd(aRet,alltrim(SQL->CRI3))
  	endif 
  	//::Criterio Desempate 04
  	if !Empty(SQL->CRI4)
  	  	aAdd(aRet,alltrim(SQL->CRI4))
  	endif                            
  	//::Criterio Desempate 05
  	if !Empty(SQL->CRI5)
  	  	aAdd(aRet,alltrim(SQL->CRI5))
  	endif   	
endif
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
                                 
Return aRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160STATUSบAutor  ณCesar A. Bianchi    บ Data ณ  18/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFUNCAO GENERICA que modifica o status final do candidato,   บฑฑ
ฑฑบ          ณconforme parametros de entrada. (Aprovado, Lista de Espera, บฑฑ
ฑฑบ          ณReprovado, Etc).                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ lJA1 - False:  Atualiza apenas a JAX                       บฑฑ
ฑฑบ          ณ lJA1 - True:   Atualiza JA1 e JAX                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160STATUS(lJA1,cCodCan,cCodPro,cCodFas,cStatus,cCodCur,cStaCur,lTodOpc)
Local   aArea 	:= GetArea()    //Controla a area aberta neste instante
Default cCodCur := ''           
Default cStaCur := ''
                  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAbre areas necessarias                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('JAX')
JAX->(dbSetOrder(1))
dbSelectArea('JA1')
JA1->(dbSetOrder(1))
                                
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza a JA1                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lJA1 
	if JA1->(dbSeek(xFilial('JA1')+ PADR(cCodCan,TamSX3("JA1_CODINS")[1]) ))
	 	RecLock('JA1',.F.)
	 	JA1->JA1_STATUS := cStatus
	 	JA1->(msUnlock())

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPonto de entrada AC160STA, executado apos a gravacao do status final do cand.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	 	if ExistBlock("AC160STA")
 			aAreaPe := getArea()
 			ExecBlock("AC160STA", .F., .F.,{cCodCan,cCodPro,cCodFas,cCodCha,cCodOpc,cStatus})
 			RestArea(aAreaPe)
  		endif
	endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza todos as opcoes do candidato na JAX ou somente a opcao selecionada, conforme parametroณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if JAX->(dbSeek(xFilial('JAX')+PADR(cCodCan,TamSX3("JA1_CODINS")[1])))
	  	if lTodOpc
		  	While alltrim(cCodCan) == alltrim(JAX->JAX_CODCAN) .and. JAX->(!Eof())
			  	RecLock('JAX',.F.)
				JAX->JAX_STATUS := cStatus
		  		JAX->(msUnlock())
		  		JAX->(dbSkip())
		  	EndDo
		else
			JAX->(dbSetOrder(4))
			JAX->(dbSeek(xFilial('JAX')+ PADR(cCodCan,TamSX3("JA1_CODINS")[1]) + PADR(cCodCur,TamSX3("JA7_CODCUR")[1]) ))
			RecLock('JAX',.F.)
		 	JAX->JAX_STATUS := cStatus
			JAX->(msUnlock())
		  	JAX->(dbSkip())
		 endif
	endif	

elseif !lJA1 .and. !Empty(cCodCur)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza somente a opcao de curso passada como parametro na JAXณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JAX->(dbSetOrder(4))
	if JAX->(dbSeek(xFilial('JAX')+ PADR(cCodCan,TamSX3("JA1_CODINS")[1]) + PADR(cCodCur,TamSX3("JA7_CODCUR")[1]) ))
		RecLock('JAX',.F.)
		JAX->JAX_STATUS := cStaCur
	  	JAX->(msUnlock())
	endif
endif          

RestArea(aArea)
Return  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160DelJMXบAutor  ณCesar A. Bianchi    บ Data ณ  25/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFUNCAO GENERICA que limpa a tabela auxiliar JMX do processa-บฑฑ
ฑฑบ          ณmento de chamadas. Esta e uma tabela desenvolvida apenas p/ บฑฑ
ฑฑบ          ณauxiliar nos criterios de desempate do PS. Apos o termino deบฑฑ
ฑฑบ          ณseu uso, todos os registros devem ser apagados, para evitar บฑฑ
ฑฑบ          ณproblemas em caso de recalculos.                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ                                                                             
ฑฑบObs.      ณEmbora esta rotina nao esteja utilizada apos o re-desenvolviบฑฑ
ฑฑบ          ณmento, mante-la no arquivo PRW para ocasioes de ambientes   บฑฑ
ฑฑบ          ณque a necessitem (clientes desatualizados.)                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function A160DelJmx()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExecuta update na JMX, filtrando apenas FILIALณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('JMX')
JMX->(dbSetOrder(1))
JMX->(dbGoTop())  
ProcRegua(JMX->(RecCount()))
While JMX->(!Eof())
	IncProc(STR0046)	
	RecLock('JMX',.F.)
	JMX->(dbDelete())
	JMX->(msUnlock())
	JMX->(dbSkip())
EndDo

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160Diss  บAutor  ณCesar A. Bianchi    บ Data ณ  20/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFUNCAO GENERICA que verifica se o processo seletivo possui  บฑฑ
ฑฑบ          ณao menos 1 questao dissetativa. Realiza esta analise para   บฑฑ
ฑฑบ          ณconsiderar ou nao a tabela JAA nas queries das funcoes      บฑฑ            
ฑฑบ          ณACAA160   												  บฑฑ            
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160Diss()
Local aArea  := getArea()    //Controla area aberta neste instante
Local cQuery := ""			 //Para uso na elaboracao de areas temporarias
Local lRet   := .F.          //Variavel de retorno da funcao

cQuery := "SELECT COUNT(*) TOTAL FROM " 
cQuery += retsqlname('JAI') + " JAI, " + retsqlname('JAM') + " JAM "
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "' " 
cQuery += " AND JAM.JAM_FILIAL = '" + xFilial('JAM') + "' " 
cQuery += " AND JAI.JAI_CODIGO = '" + cCodPro + "' " 
cQuery += " AND JAI.JAI_FASE = '" + cCodFas + "' "
cQuery += " AND JAI.JAI_CODGAB = JAM.JAM_CODGAB " 
cQuery += " AND JAM.JAM_TIPO = '1' "
cQuery += " AND JAI.D_E_L_E_T_ <> '*' " 
cQuery += " AND JAM.D_E_L_E_T_ <> '*' " 
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQL",.F.,.F.)
lRet := iif(SQL->TOTAL > 0,.T.,.F.)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
   
RestArea(aArea)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160Fase  บAutor  ณCesar A. Bianchi    บ Data ณ  22/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFUNCAO GENERICA que retorna se esta eh a ultima fase do PS. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160Fase()
Local cQuery := ""			//Para uso na elaboracao de areas temporarias
Local lRet 	 := .F.         //Variavel de retorno da funcao
                             
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta query retornando se fase eh final ou naoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT JAI.JAI_FINAL FINAL FROM " + retsqlname('JAI') + " JAI "
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "' "
cQuery += " 	AND JAI.JAI_CODIGO = '" + cCodPro + "' " 
cQuery += " 	AND JAI.JAI_FASE = '" + cCodFas + "' " 
cQuery += " 	AND JAI.JAI_DTNOR = '" + dtos(dData) + "' " 
if lAgenda
	cQuery += " AND JAI.JAI_HRNDE = '" + cHoraI + "' " 
	cQuery += " AND JAI.JAI_HRNATE = '"+ cHoraF + "' "    
endif
cQuery += " 	AND JAI.D_E_L_E_T_ <> '*' " 
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQL",.F.,.F.)
lRet := iif(SQL->FINAL == '1' .or. empty(SQL->FINAL),.T.,.F.)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC160MVPROบAutor  ณCesar A. Bianchi    บ Data ณ  02/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o numero de processamento do paramentro MV_ACPROCC  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AC160MVPRO()
Local cRet := ''
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณControla o numero de Processamento MV_ACPROCC, atualizando o parametroณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cRet := Soma1(GetMv("MV_ACPROCC"))
dbSelectArea("SX6")
SX6->(dbSetOrder(1))
if SX6->( dbSeek(xFilial('SX6') + "MV_ACPROCC") )
	RecLock("SX6", .F.)
	SX6->X6_CONTEUD := cRet
	SX6->(msUnLock())
EndIf

Return cRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160CHAM  บAutor  ณCesar A. Bianchi    บ Data ณ  26/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFUNCAO GENERICA para gravacao do numero de chamada na opcao บฑฑ
ฑฑบ          ณaprovada do candidato.                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160CHAM(cCodCan,cCodCur)
Local aArea := getArea()   //Controla a area aberta neste instante
              
dbSelectArea('JAV')
JAV->(dbSetOrder(1))
if JAV->(dbSeek(xFilial('JAV')+ PADR(cCodCan,TamSX3("JA1_CODINS")[1]) + PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) + PADR(cCodFas, TamSx3("JA8_FASE")[1]) +cCodCur))
	RecLock('JAV',.F.)
	JAV->JAV_CHAMAD := cCodCha
	JAV->JAV_PROCES := cAcProc
	JAV->(msUnlock())
endif
      
RestArea(aArea)
Return
    
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160STACOMบAutor  ณCesar A. Bianchi    บ Data ณ  11/09/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFUNCAO GENERICA que grava o status do candidato aprovado na บฑฑ
ฑฑบ          ณJAV_STATUS, utilizado pelo monitor de comunicacoes (ACAA170)บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160STACOM(cCodCan,cCodCur,cStat)
Local lRet 	   := .F.               	//Variavel de retorno da funcao
Local aArea    := getArea()             //Controla a area aberta neste instante
Local aAreaJAV := JAV->(getArea())      //Controla a area aberta da JAV

dbSelectArea('JAV')
JAV->(dbSetOrder(1))
if JAV->(dbSeek(xFilial('JAV')+PADR(cCodCan,TamSX3("JA1_CODINS")[1]) + PADR(cCodPro,TamSX3("JA8_CODIGO")[1]) + PADR(cCodFas, TamSx3("JA8_FASE")[1]) +cCodCur))
	RecLock('JAV',.F.)
	JAV->JAV_STATUS := cStat
	JAV->(msUnlock())
	lRet := .T.
endif
 
RestArea(aAreaJAV)
RestArea(aArea)
Return lRet
                             
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160OrdDesบAutor  ณCesar A. Bianchi    บ Data ณ  16/09/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFUNCAO GENERICA que retorna o Cod. Disciplina e a ordem de  บฑฑ
ฑฑบ          ณdesempate da mesma dentro da JA8.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160OrdDes(cCodCur)
Local aRet      := {}                   //Array de retorno da funcao
Local cQuery    := ""					//Para uso na elaboracao de areas temporarias
Default cCodCur := Posicione('JA8',1,xFilial('JA8')+cCodPro+cCodFas,"JA8_CODCUR")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona todas as disciplinas do PS/curso que possuem ordem de desempateณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT JA8.JA8_CODDIS CODDIS, JA8.JA8_ORDDES ORDEM FROM " + retsqlname('JA8') + " JA8 "
cQuery += " WHERE JA8.JA8_FILIAL = '" + xFilial('JA8') + "'"
cQuery += "  	AND JA8.JA8_CODIGO = '" + cCodPro + "'"
cQuery += " 	AND JA8.JA8_FASE = '" + cCodFas + "'"
cQuery += " 	AND JA8.JA8_CODCUR = '" + cCodCur + "'"
cQuery += " 	AND JA8.JA8_CRIDES = '1' " //Somente Criterio de Desempate igual a SIM
cQuery += " 	AND JA8.D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY JA8.JA8_ORDDES ASC "
cQuery := ChangeQuery(cQuery)                         
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQL",.F.,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona no vetor de retorno, o cod disciplina e sua ordem de desempateณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While SQL->(!Eof())
	aAdd(aRet,{cCodCur,SQL->CODDIS,SQL->ORDEM})
	SQL->(dbSkip())
EndDo
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)

Return aRet  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160PriChaบAutor  ณCesar A. Bianchi    บ Data ณ  17/09/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFUNCAO GENERICA que retorna se o usuario esta executando a  บฑฑ
ฑฑบ          ณprimeira chamada e a primeira opcao para controlar a grava- บฑฑ
ฑฑบ          ณdo campo JAV_POSIPR.                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160PriCha()
Local lRet := .F.     		//Variavel de retorno da funcao

lRet := alltrim(cCodOpc) == "01" .and. alltrim(cCodCha) = '001'

Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160StaAntบAutor  ณCesar A. Bianchi    บ Data ณ  14/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFUNCAO GENERICA que retorna o status anterior do candidato, บฑฑ
ฑฑบ          ณantes do processamento de chamadas. (Conf. Free, Inscricao  บฑฑ
ฑฑบ          ณPaga, etc.												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160StaAnt()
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
ฑฑบPrograma  ณA160MatAtuบAutor  ณCesar A. Bianchi    บ Data ณ  14/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFUNCAO GENERICA que verifica se possui algum candidato ja   บฑฑ
ฑฑบ          ณmatriculado antes de realizar o reprocessamento atraves do  บฑฑ
ฑฑบ          ณparametro "Forca Recalculo" 								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160MatAlu()
Local cQuery := ""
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
ฑฑบPrograma  ณAC160GabExบAutor  ณCesar A. Bianchi    บ Data ณ  10/22/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFUNCAO GENERICA que verifica se o processamento de gabarito บฑฑ
ฑฑบ          ณdesta fase/data/hora foi executada.                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160GabEx()
Local cQuery := ""
Local lRet   := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se esta data/hora/fase teve o gabarito processado.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JAI') + " JAI "
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "'"
cQuery += "		AND JAI.JAI_CODIGO = '" + cCodPro + "'"
cQuery += " 	AND JAI.JAI_DTNOR = '" + dtos(dData) + "'"
if lAgenda
	cQuery += " AND JAI.JAI_HRNDE = '" + cHoraI + "'"
	cQuery += " AND JAI.JAI_HRNATE = '" + cHoraF + "'"
endif
cQuery += " 	AND JAI.JAI_STATUS = '1' "
cQuery += " 	AND JAI.D_E_L_E_T_ <> '*'"
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQL",.F.,.F.)
if SQL->TOTAL <= 0
	lRet := .F.
	Aviso(STR0018,STR0069,{STR0022})	
endif
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA160RepZerบAutor  ณCesar A. Bianchi    บ Data ณ  19/01/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณReprova todos os candidatos que zeraram no PS.              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A160RepZer()
Local cQuery := ""
Local aArea := getArea()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona os candidatos que zeraram no PSณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT JA1.JA1_CODINS CODCAN, JAX.JAX_CODCUR CODCUR FROM " 
cQuery += retsqlname('JA1') + " JA1, " + retsqlname('JAV') + " JAV, " + retsqlname('JAX')  + " JAX " 
cQuery += " WHERE JA1.JA1_FILIAL = '" + xFilial('JA1') + "'"
cQuery += " 	AND JAV.JAV_FILIAL = '" + xFilial('JAV') + "'"
cQuery += " 	AND JAX.JAX_FILIAL = '" + xFilial('JAX') + "'"
cQuery += " 	AND JA1.JA1_CODINS = JAV.JAV_CODCAN "
cQuery += " 	AND JAV.JAV_CODCAN = JAX.JAX_CODCAN "
cQuery += " 	AND JAV.JAV_PONTUA <= 0 "
cQuery += " 	AND	JAV.JAV_CODPRO = '" + cCodPro + "'"
cQuery += "     AND JAX.JAX_ITEM = '" + cCodOpc + "'"                   		//Somente opcao marcada na wizard 
cQuery += "     AND JAX.JAX_CODCUR = JAV.JAV_CODCUR "
if !lForca
	cQuery += " 	AND JAX.JAX_STATUS NOT IN ('02','07','11') "  				//Opcoes desclassificadas
	cQuery += "     AND JA1.JA1_STATUS NOT IN ('02','05','06','10','11')"   	//Alunos desclassificados e aprovados.
else
	cQuery += " 	AND JAX.JAX_STATUS NOT IN ('07','11') "  			   		//Opcoes desclassificadas
	cQuery += "     AND JA1.JA1_STATUS NOT IN ('05','06','10','11') "  	 		//Alunos desclassificados
endif
cQuery += " 	AND JAV.D_E_L_E_T_ <> '*' "
cQuery += " 	AND JA1.D_E_L_E_T_ <> '*' "
cQuery += " 	AND JAX.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TCQ",.F.,.F.) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtribui o status de nao-aprovado a cada candidato/opcaoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While TCQ->(!EOF())
	A160STATUS(.T.,TCQ->CODCAN,cCodPro,cCodFas,'02',TCQ->CODCUR,'02',.T.)
	TCQ->(dbSkip())
EndDo
TCQ->(dbCloseArea())

RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ AjustaSx    บ Autor ณ Viviane Miam       บ Data ณ  20/10/06 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Funcao para ajuste do dicionario de dados                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Processamento de Chamadas      บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AjustaSX()
Local aArea   := GetArea()     //Controla area aberta neste instante
Local aGravaSx := {}           //Array com os itens do arquivo SX a ser alterado
Local aEstrut  := {}           //Array com a estrutura dos arquivos SX a serem alterados
Local i,j                      //Controle do laco For/Next

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณModificacoes que ja existiam antes do re-desenvolvimento desta rotinaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea( "SIX" )
SIX->( dbSetOrder(1) )            
if ! SIX->( dbSeek( "JAM"+"5" ) )
	RecLock("SIX", .T. )
	SIX->INDICE 	 := "JAM"
	SIX->ORDEM 		 := "5"  
	SIX->CHAVE		 := "JAM_FILIAL+JAM_CODGAB+JAM_TIPO"
	SIX->DESCRICAO	 := "Cod.Gabarito + Tipo Questao"
	SIX->DESCSPA	 := "Cod.Gabarito + Tipo Questao"
	SIX->DESCENG	 := "Cod.Gabarito + Tipo Questao"
	SIX->PROPRI		 :=	"S"
	SIX->NICKNAME	 :=	""
	SIX->SHOWPESQ	 :=	"S"
	SIX->( msUnlock() )
endif

dbSelectArea("SX3")
SX3->(dbSetOrder(1))
If dbSeek("JA7"+"13")
	RecLock("SX3",.F.)
    SX3->X3_VISUAL := "V"     
    SX3->( msUnlock() ) 
EndIf
If dbSeek("JA7"+"14")
  	RecLock("SX3",.F.)
	SX3->X3_VISUAL := "V"    
    SX3->( msUnlock() )    
EndIf
      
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
               
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDesativa os campos JAI_NOVAIN e JAI_CHAMAณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if SX3->(dbSeek("JAI_NOVAIN")) .and. alltrim(SX3->X3_USADO) != "€€€€€€€€€€€€€€€" 
	RecLock("SX3",.F.)
	SX3->X3_USADO := "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV := "A"
	SX3->(msUnlock())	
endif
if SX3->(dbSeek("JAI_CHAMA")) .and. alltrim(SX3->X3_USADO) != "€€€€€€€€€€€€€€€" 
	RecLock("SX3",.F.)
	SX3->X3_USADO := "€€€€€€€€€€€€€€€"
	SX3->X3_RESERV := "A"
	SX3->(msUnlock())	
endif  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria o campo JAI_CONTRO - Obrigatorio em todos os clientes, independente de UPDATESณ
//ณEste campo controla se o usuario executou o processamento de chamadas utilizando o ณ
//|intervalo de inscricao De/Ate. Para casos em que o cliente executou com intervalo  ณ
//|igual a SIM, a eficacia da ordenacao final NAO EH GARANTIDA, pois existe a possibi-ณ
//|lidade de manipulacao de resultados a partir desta intervencao do usuario.         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('SX3')
SX3->(dbSetOrder(2))
If SX3->( !dbSeek("JAI_CONTRO" ) )
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณObtem a quantidade de campos na JAI para incrementar o X3_ORDEMณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	SX3->(dbSetOrder(1))
	SX3->(dbSeek('JAI01'))
	i:=1
	While SX3->X3_ARQUIVO == "JAI"
		i++
		SX3->(dbSkip())
	End	
	RecLock("SX3", .T.) 
	SX3->X3_ARQUIVO	:= "JAI"
	SX3->X3_CAMPO	:= "JAI_CONTRO"
	SX3->X3_ORDEM	:= alltrim(str(i++))
	SX3->X3_TIPO	:= "C"
	SX3->X3_TAMANHO	:= 1
	SX3->X3_DECIMAL := 0
	SX3->X3_TITULO	:= "Cont. Insc."
	SX3->X3_TITSPA  := "Cont. Insc."
	SX3->X3_TITENG  := "Cont. Insc."
	SX3->X3_DESCRIC	:= "Controla intervalo Insc."
	SX3->X3_DESCSPA := "Controla intervalo Insc."
	SX3->X3_DESCENG := "Controla intervalo Insc."
	SX3->X3_PICTURE := "@!"
	SX3->X3_VALID   := ""
	SX3->X3_USADO	:= "€€€€€€€€€€€€€€"
	SX3->X3_RELACAO := ""
	SX3->X3_F3		:= ""
	SX3->X3_NIVEL	:= 1
	SX3->X3_RESERV	:= "€"
	SX3->X3_VISUAL  := "V"	
	SX3->X3_CONTEXT	:= "R"
	SX3->X3_BROWSE 	:= "N"
	SX3->X3_PYME   	:= "S"
	SX3->X3_WHEN	:= ".F."
	SX3->X3_CBOX	:= "1=Nao;2=Sim;"	
	SX3->X3_CBOXSPA := "1=Nao;2=Sim;"
	SX3->X3_CBOXENG := "1=Nao;2=Sim;"
	SX3->(msUnlock())
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza o banco com o SX3, para a tabela JAIณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
if Select("JAI") > 0
	JAI->(dbCloseArea())
endif
X31UpdTable('JAI')
TcRefresh("JAI")
dbSelectArea('JAI')
JAI->(dbSetOrder(1))
JAI->(dbCloseArea())
dbSelectArea('JAI')

RestArea(aArea)
Return 
