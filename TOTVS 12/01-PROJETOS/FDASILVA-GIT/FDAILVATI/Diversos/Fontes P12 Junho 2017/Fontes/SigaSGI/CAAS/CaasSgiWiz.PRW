#INCLUDE "PROTHEUS.CH"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºClasse    ³CAASSGIWizºAutor  ³Cesar A. Bianchi    º Data ³  11/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera a interface tipo Wizard para geracao dos arquivos do   º±±
±±º          ³CAAS-SGI. (Consulting As a Service - SGI)                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SGI - 10.12                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CaasSgiWiz
Local oWizard :=  CaasSgiWiz():New(Nil,"",.F.)
	oWizard:ShowWizard()
Return

Class CaasSgiWiz
	data oDlgWiz
	data lActive
	data cPathOrig
	data cFileOrig
	data cPathDest
	data cFileDest
	data cWindowTitle
	data cSubTitle
	data cDescription
	data nFrequencia
	data lAnual
	data lMensal
	data oTask
	data cStartPath
			
	Method New(oOwner,cPathOrig,lShow) CONSTRUCTOR	   	//Metodo Construtor. Apenas inicializa objeto e seta variaveis com "vazio"
	Method StartWizard()								//Cria os objetos da interface grafica	
	Method ShowWizard()									//Exibe a interface grafica
	Method CloseWizard()								//Fecha a interface grafica e destroy objetos graficos.
	Method ChangeFreq(cOption)							//Altera a opcao de Frequencia, conforme clique do usuario no Painel II
	Method Process()									//Inicia o Processamento de Criacao do CSV.
	Method MoveFile()									//Move o arquivo CSV do caminho original para o caminho de destino
	Method ValidFreq() 									//Valida se o usuario escolheu uma Frequencia (Anual ou Mensal)
	Method TrataNomeCsv()								//Trata a extensao do arquivo. Obriga a ser .CSV mesmo que usuario coloque outra.
	Method SetStartPath()								//Coleta qual eh o startpath definido no totvsappserver.ini

Endclass
 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |New 										º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |11/02/10   								º
ºDescription: |Metodo Construtor da classe CassSgiWiz	º
ºAplication:  |MP10 - SGI 								º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method New(oOwner,cPathOrig,lShow) class CaasSgiWiz
Default cPathOrig := ""
Default lShow := .F.

::oTask 		:= oOwner
::oDlgWiz		:= Nil
::cPathDest 	:= Space(50)
::cFileDest		:= Space(50)
::cPathOrig		:= cPathOrig
::lActive 		:= .F.
::oDlgWiz		:= Nil
::cWindowTitle	:= ""
::cSubTitle		:= ""
::cDescription	:= ""
::nFrequencia	:= 0 //0 - Indefinido, 1 - Anual, 2 - Mensal
::lAnual		:= .F.
::lMensal		:= .F.
::cFileOrig		:= ""
::cStartPath	:= ""
::SetStartPath()
::StartWizard()

if lShow	
	::ShowWizard()
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |StartWizard								º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |11/02/10   								º
ºDescription: |Monta a interface tipo "Wizard" 			º
ºAplication:  |MP10 - SGI 								º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method StartWizard() class CaasSgiWiz
Local oBoxFreq
Local oChkMes
Local oChkAnu
Local oSayNomeDes
Local oGetDes
Local oSay
Local oSayDestino
Local oGetDestino
Local oButDestino

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o objeto oDlgWizard³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
::cWindowTitle 	:= "CAAS - Plano de Contas Referencias"
::cSubTitle		:= "Assistente para exportação dos dados. Clique no botão avançar para proseguir com a exportação."
::cDescription	:= "Este wizard realiza a exportação dos dados obridos para um arquivo .csv, de acordo com a parametrização do usuário."
::oDlgWiz 		:= APWizard():New(::cSubTitle,""/*<chMsg>*/,::cWindowTitle,::cDescription, {||  .T.}/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/,,,/*<.lNoFirst.>*/ )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o painel II ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
::oDlgWiz:NewPanel(::cWindowTitle/*<chTitle>*/,"Selecione abaixo a frequencia dos dados exportados" /*<chMsg>*/,{ ||.T.}/*<bBack>*/,{|| ::ValidFreq() }/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o box "Frequencia dos Dados"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBoxFreq:= TGROUP():Create(::oDlgWiz:oMPanel[2])
oBoxFreq:cName		   	 := "oBoxFreq"
oBoxFreq:cCaption		 := "Frequencia dos dados"
oBoxFreq:nLeft			 := 170
oBoxFreq:nTop			 := 170
oBoxFreq:nWidth 	   	 := 250
oBoxFreq:nHeight 	   	 := 70
oBoxFreq:lShowHint		 := .F.
oBoxFreq:lReadOnly		 := .F.
oBoxFreq:Align			 := 0
oBoxFreq:lVisibleControl := .T.
oBoxFreq:nClrText 	  	 := CLR_HBLUE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o objeto checkBox "Mensal"       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oChkMes:= TCHECKBOX():Create(::oDlgWiz:oMPanel[2])
oChkMes:cName	 		:= "oChkMes"
oChkMes:cCaption 		:= "Mensal"
oChkMes:nLeft 	  		:= 270
oChkMes:nTop  			:= 185
oChkMes:nWidth 			:= 130
oChkMes:nHeight 		:= 15
oChkMes:lShowHint 		:= .F.
oChkMes:lReadOnly 		:= .F.
oChkMes:Align 			:= 0
oChkMes:cVariable 		:= "::lMensal"
oChkMes:bSetGet 		:= {|u| If(PCount()>0,::lMensal:=u,::lMensal) }
oChkMes:lVisibleControl := .T.
oChkMes:blClicked  		:= {|| ::ChangeFreq("Mes") }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o objeto checkBox "Anual"       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oChkAnu:= TCHECKBOX():Create(::oDlgWiz:oMPanel[2])
oChkAnu:cName 			:= "oChkAnu"
oChkAnu:cCaption 		:= "Anual"
oChkAnu:nLeft 			:= 270
oChkAnu:nTop  			:= 210
oChkAnu:nWidth 			:= 130
oChkAnu:nHeight 		:= 15
oChkAnu:lShowHint 		:= .F.
oChkAnu:lReadOnly 		:= .F.
oChkAnu:Align 			:= 0
oChkAnu:cVariable 		:= "lAnual"
oChkAnu:bSetGet 		:= {|u| If(PCount()>0,::lAnual:=u,::lAnual) }
oChkAnu:lVisibleControl := .T.
oChkAnu:blClicked  		:= {||::ChangeFreq("Ano")}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o painel III³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
::oDlgWiz:NewPanel(::cWindowTitle/*<chTitle>*/,"Selecione abaixo o destino do arquivo de exportação e o nome desejado." /*<chMsg>*/,{ ||.T.}/*<bBack>*/,{|| .T. }/*<bNext>*/, {|| ::TrataNomeCsv() .and. ::Process()}/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Say "Salvar Arquivo em:"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayNomDes:= TSAY():Create(::oDlgWiz:oMPanel[3])
oSayNomDes:cName				:= "oSayNomDes"
oSayNomDes:cCaption 			:= "Nome do Arquivo .csv"
oSayNomDes:nLeft 				:= 20
oSayNomDes:nTop 				:= 60
oSayNomDes:nWidth 	   			:= 130
oSayNomDes:nHeight 				:= 15
oSayNomDes:lShowHint 			:= .F.
oSayNomDes:lReadOnly 			:= .F.
oSayNomDes:Align 				:= 0
oSayNomDes:lVisibleControl		:= .T.
oSayNomDes:lWordWrap 	  		:= .F.
oSayNomDes:lTransparent 		:= .F.
oSayNomDes:nClrText 			:= CLR_HBLUE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Get "Salvar Arquivo em:"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetNomDes:= TGET():Create(::oDlgWiz:oMPanel[3])
oGetNomDes:cName 	 		:= "oGetNomDes"
oGetNomDes:nLeft 	 		:= 125
oGetNomDes:nTop 	 		:= 60
oGetNomDes:nWidth 	 		:= 350
oGetNomDes:nHeight 	 		:= 20
oGetNomDes:lShowHint 		:= .F.
oGetNomDes:lReadOnly 		:= .F.
oGetNomDes:Align 	 		:= 0
oGetNomDes:lVisibleControl := .T.
oGetNomDes:lPassword 		:= .F.
oGetNomDes:lHasButton		:= .F.
oGetNomDes:cVariable 		:= "::cFileDest"
oGetNomDes:bSetGet 		 	:= {|u| If(PCount()>0,::cFileDest:=u,::cFileDest)}
oGetNomDes:Picture   		:= "@!"
oGetNomDes:bWhen     		:= {|| .T. }
oGetNomDes:bChange			:= {|| .T. }
oGetNomDes:bValid			:= {|| .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Say "Salvar Arquivo em:"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayDestino:= TSAY():Create(::oDlgWiz:oMPanel[3])
oSayDestino:cName				:= "oSayDestino"
oSayDestino:cCaption 			:= "Salvar arquivo em:"
oSayDestino:nLeft 				:= 20
oSayDestino:nTop 				:= 90
oSayDestino:nWidth 	   			:= 130
oSayDestino:nHeight 			:= 15
oSayDestino:lShowHint 			:= .F.
oSayDestino:lReadOnly 			:= .F.
oSayDestino:Align 				:= 0
oSayDestino:lVisibleControl		:= .T.                 
oSayDestino:lWordWrap 	  		:= .F.
oSayDestino:lTransparent 		:= .F.
oSayDestino:nClrText 			:= CLR_HBLUE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Get "Salvar Arquivo em:"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetDestino:= TGET():Create(::oDlgWiz:oMPanel[3])
oGetDestino:cName 	 		:= "oGetDestino"
oGetDestino:nLeft 	 		:= 125
oGetDestino:nTop 	 		:= 90
oGetDestino:nWidth 	 		:= 350
oGetDestino:nHeight 	 	:= 20
oGetDestino:lShowHint 		:= .F.
oGetDestino:lReadOnly 		:= .F.
oGetDestino:Align 	 		:= 0
oGetDestino:lVisibleControl := .T.
oGetDestino:lPassword 		:= .F.
oGetDestino:lHasButton		:= .F.
oGetDestino:cVariable 		:= "::cPathDest"
oGetDestino:bSetGet 	 	:= {|u| If(PCount()>0,::cPathDest:=u,::cPathDest)}
oGetDestino:Picture   		:= "@!"
oGetDestino:bWhen     		:= {|| .F. }
oGetDestino:bChange			:= {|| .T. }
oGetDestino:bValid			:= {|| .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Botao "Procurar"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oButDestino:= TButton():Create(::oDlgWiz:oMPanel[3])
oButDestino:cName 		:= "oButDestino"
oButDestino:cCaption 	:= "Procurar"
oButDestino:nLeft 		:= 480
oButDestino:nTop  		:= 085
oButDestino:nWidth    	:= 80
oButDestino:nHeight 	:= 30
oButDestino:lShowHint 	:= .F.
oButDestino:lReadOnly 	:= .F.
oButDestino:Align 		:= 0
oButDestino:bAction 	:= {|| ::cPathDest := cGetFile('Todos|*.*','Destino dos Arquivos Exportados',0,'C:\',.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD+GETF_NETWORKDRIVE+GETF_RETDIRECTORY,.F.) }

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |ShowWizard								º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |11/02/10   								º
ºDescription: |Exibe a interface Wizard		 			º
ºAplication:  |MP10 - SGI 								º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method ShowWizard() class CaasSgiWiz

::oDlgWiz:Activate(.T./*<.lCenter.>*/,/*<bValid>*/, /*<bInit>*/, /*<bWhen>*/)
::lActive := .T.

Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |CloseWizard								º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |11/02/10   								º
ºDescription: |Fecha a Interface Wizard		 			º
ºAplication:  |MP10 - SGI 								º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method CloseWizard() class CaasSgiWiz

::oDlgWiz:End()
::lActive := .F.

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |ChangeFreq								º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |11/02/10   								º
ºDescription: |Altera a opcao de frequencia Marcada		º
ºAplication:  |MP10 - SGI 								º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method ChangeFreq(cOption) class CaasSgiWiz

Do Case
	Case alltrim(cOption) == "Ano"
		::nFrequencia := 1
		::lAnual  := .T.
		::lMensal := .F.	
	Case alltrim(cOption) == "Mes"
		::nFrequencia := 2
		::lAnual  := .F.
		::lMensal := .T.
	Case alltrim(cOption) == "Dia"
		::nFrequencia := 3
EndCase

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |Process									º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |11/02/10   								º
ºDescription: |Executa a criacao do arquivo CSV.		º
ºAplication:  |MP10 - SGI 								º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method Process() class CaasSgiWiz
Local nX := 1
Local lRet := .F.
Local cMsg := 'Confirma a geração do arquivo CSV. Este processo podera levar alguns minutos dependendo da performance '
cMsg += ' do computador. Após seu ínicio não sera possível cancelar a operação. '

if MsgYesNo(cMsg)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chama a funcao que cria o CSV³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//1 ANUAL , 2 - MENSAL
	
	Processa( { || ::cPathOrig := CaasCreateCsv(::nFrequencia,::cStartPath,Self) }, "Gerando arquivo CSV" )

	//Obtem o nome do arquivo de origem
	nX := len(::cPathOrig)
	::cFileOrig := ""
	While nX >= 0
		if substr(::cPathOrig,nX,1) != "\" .and. substr(::cPathOrig,nX,1) != "/"
			::cFileOrig := substr(::cPathOrig,nX,1) + ::cFileOrig
		else
			exit
		endif	
		nX--	
	EndDO
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Move e renomeia o arquivo para o caminho definido pelo usuario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := ::MoveFile()
else
	MsgInfo('Geração cancelada')
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |MoveFile									º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |11/02/10   								º
ºDescription: |Move o Arquivo para o caminho definido 	º
ºAplication:  |MP10 - SGI 								º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method MoveFile() class CaasSgiWiz
Local lRet := .F.

if File(::cPathOrig)
	//Copia o arquivo.
	If CpyS2T(::cPathOrig,::cPathDest,.F.)
		//Renomeia o arquivo copiado.	
		if fRename(::cPathDest+::cFileOrig,::cPathDest+::cFileDest) <> -1
			MsgInfo('Processo concluido com sucesso')			
			lRet := .T.
			
			//Exclui o arquivo de origem.
			FErase(::cPathOrig)
		else
			MsgInfo('Falha ao renomear o arquivo CSV para ' + ::cFileDest)
		endif	
	else
		MsgInfo('Falha ao mover arquivo do TotvsAppServer para o caminho/estação indicada. Processo Abortado.')
	endif
else
	MsgInfo('Nao encontrou o arquivo de origem.')
endif
      
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |ValidFreq								º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |11/02/10   								º
ºDescription: |Valida se ao menos uma opcao foi escolhidº
ºAplication:  |MP10 - SGI 								º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method ValidFreq() class CaasSgiWiz
Local lRet := .T.

if !::lAnual .and. !::lMensal
	lRet := .F.
	MsgInfo("É necessário escolher a frequencia (Anual ou Mensal) antes de prosseguir")
endif
      
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |TrataNomeCsv								º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |11/02/10   								º
ºDescription: |Verifica se o usuario digitou a extensao º
º             |do arquivo no nome de destino			º
ºAplication:  |MP10 - SGI 								º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method TrataNomeCsv() Class CaasSgiWiz
Local lRet := .T.
Local cAux := ""
Local nX   := 1

::cFileDest := AllTrim(::cFileDest)

//Valida se o usuario adicionou a extensao .CSV
if !Empty(::cFileDest)
	For nX := 1 to len(::cFileDest)
		if substr(::cFileDest,nX,1)	 != "."
			cAux += substr(::cFileDest,nX,1)		
		else
			exit
		endif
	Next nX
	cAux += ".CSV"
	::cFileDest := cAux
else
	MsgInfo('É necessário atribuir um nome ao arquivo de destino')
	lRet := .F.
endif


//Valida se o usuario definiu o caminho de destino      
if Empty(::cPathDest) .and. lRet
	msgInfo('É necessário definir o caminho de destino do arquivo a ser exportado')
	lRet := .F.
endif
           
Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |SetStartPath								º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |11/02/10   								º
ºDescription: |Define o caminho "StartPath", presente   º
º             |no totvsappserver.ini				    º
ºAplication:  |MP10 - SGI 								º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method SetStartPath() class CaasSgiWiz
Local cIniFile	:= GetAdv97()
::cStartPath := GetPvProfString( GetEnvServer(), "StartPath" , "", cIniFile )
Return