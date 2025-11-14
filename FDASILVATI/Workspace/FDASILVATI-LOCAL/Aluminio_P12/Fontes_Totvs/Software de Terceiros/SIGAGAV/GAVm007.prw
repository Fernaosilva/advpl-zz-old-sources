#INCLUDE "GAVM007.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "COLORS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVM007  ³ Autor ³ Ricardo Camargo       ³ Data ³ 15/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Importacao de arquivos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void GAVM007(void)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVM007
Private oWizard
Private nMetGlob
Private nMetParc
Private oRadioArq
Private nRadioArq

Private cText
Private cArq		:= replicate( " ", 80 )
Private cHeader 	:= STR0037 // "Importação de Assuntos"
//Private cTpArq	:= "Delimitado (*.csv)|*.CSV|Colunado (*.txt)|*.TXT|)"
Private cTpArq		:= STR0038 // "Delimitado (*.csv)|*.CSV|"
Private cDelim		:= AllTrim(SuperGetMV("MV_GAVDELI",.F.,';'))
Private nLinCabec	:= 1 // Padrão sem linha de cabeçalho
Private cCabec		:= "" // String com o cabeçalho do arquivo original, se houver

Private INCLUI	:= .T.
Private ALTERA	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado p/modulo SIGAGAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ! AmIIn(65)
	Return .F.
endif

cText 	:= 	STR0001 + ; //"Esta rotina tem por objetivo importar novos cadastros de assuntos, através "
			STR0002 + ; //"de um arquivo padrão CSV (delimitado) ou TXT (colunado), e armazena-los na tabela "
			STR0003 + CRLF + ; //"correspondente do sistema."
			STR0004 + CRLF + CRLF + ; //"Para referência do conteúdo das colunas, refira-se ao cadastro de assuntos."
			STR0005 + ; //"Caso seja encontrada alguma anormalidade nesta importação, a rotina irá "
			STR0006 //"gerar um relatório contendo as inconsistências."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Primeiro Painel - Abertura     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE WIZARD oWizard 	TITLE STR0022 ; // "Carga em Lote de Dados"
							HEADER cHeader ; 
							MESSAGE STR0023 ; // "Apresentação."
							TEXT cText ;
							NEXT { || .T. } ;
							FINISH {|| .T.} PANEL
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Segundo Painel - Arquivo e Contrato ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CREATE PANEL oWizard 	HEADER cHeader ;
							MESSAGE STR0039 ;//"Selecione os dados que deseja importar"
							BACK {|| .T. } ;
							NEXT {|| .T. } ;
							FINISH {|| .F. } ;
							PANEL         
	
	oPanel := oWizard:GetPanel( 2 )
	
	@ 15, 08 GROUP oGrpCon 	TO 90, 130 LABEL STR0040 OF oPanel PIXEL DESIGN//"Cadastro a ser importado"
	     
	//"Clientes"//"Contatos"//"Timekeepers"//"Contratos"//"Assuntos"//"Plano de Contas"
	@ 25,35 Radio oRadioArq Var nRadioArq Items STR0041,STR0042,STR0043,STR0044,STR0045,STR0046 3D ;
								Size 70,10 Of oPanel PIXEL DESIGN

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Segundo Painel - Arquivo e Contrato ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CREATE PANEL oWizard 	HEADER cHeader ;
							MESSAGE STR0024 ; // "Selecione o arquivo e informe os parâmetros para importação."
							BACK {|| .T. } ;
							NEXT {|| ! empty( cDelim ) .and. ! empty( cArq ) } ;
							FINISH {|| .F. } ;
							PANEL         
	
	oPanel := oWizard:GetPanel( 3 )
	
	@ 10, 08 GROUP oGrpCon 	TO 40, 280 LABEL STR0007 ; //"Selecione um arquivo."
							OF oPanel ;
							PIXEL ;
	     					DESIGN

	@ 20, 15 MSGET oArq 	VAR cArq WHEN .F. OF oPanel SIZE 140, 10 PIXEL ;
							MESSAGE STR0008 ; //"Utilize o botão ao lado para selecionar"

	DEFINE SBUTTON oButArq 	FROM 21, 160 ;
					 		TYPE 14 ;
					 		ACTION cArq := cGetFile(cTpArq, , 0, "SERVIDOR\", .T., GETF_ONLYSERVER) ; // "SERVIDOR"  STR0025
					 		OF oPanel ;
					 		ENABLE
	
	@ 50, 08 GROUP oGrpCon 	TO 130, 280 LABEL STR0009 ; //"Informe as configurações do arquivo."
							OF oPanel ;
							PIXEL ;
	     					DESIGN
	     
  	@ 60,20 SAY STR0010 OF oPanel SIZE 35,8 PIXEL   //"Delimitador"
	@ 60,60 MSGET oDelim	VAR cDelim  ;
							PICTURE "@!" ;
							VALID !empty(cDelim) ;
							MESSAGE STR0011 ; //"Informe um delimitador de campo."
							OF oPanel SIZE 10,8 PIXEL 
                         	
	@ 80,20 Radio oRadio Var nLinCabec ;
						Items STR0012, ; // "Sem linha de cabeçalho."
						STR0013 ; // "Com linha de cabeçalho." 
						3D Size 70,10 Of oPanel PIXEL DESIGN

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Terceiro Painel - Confirmacao  / Processamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CREATE PANEL oWizard 	HEADER cHeader ;
							MESSAGE STR0026 ; // "Confirmação dos dados e início de processamento."
							BACK {|| .T. } ;
							NEXT {|| .T. } ;
							FINISH {|| .F. } ;
							PANEL         
							
	oPanel := oWizard:GetPanel( 4 )

	@ 010, 010 SAY STR0016 OF oPanel SIZE 140, 8 PIXEL   //"Arquivo"
	@ 010, 050 SAY cArq  OF oPanel SIZE 140, 8 COLOR CLR_HBLUE PIXEL  
	
	@ 030, 010 SAY  STR0010 OF oPanel SIZE 140, 8 PIXEL   //"Delimitador"
	@ 030, 050 SAY  cDelim  OF oPanel SIZE 140, 8 COLOR CLR_HBLUE PIXEL	
	
	@ 050, 010 SAY if(nLinCabec==1,STR0012,STR0013) OF oPanel SIZE 140,8 COLOR CLR_HBLUE PIXEL

                                       
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Quarto Painel - Processamento                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CREATE PANEL oWizard 	HEADER cHeader ;
							MESSAGE STR0027 ; // "Processamento da Importação."
							BACK {|| .T. } ;
							NEXT {|| .T. } ;
							FINISH {|| .T. } ;
							EXEC {|| CursorWait(), GVM007Pro( oWizard ), CursorArrow() } ;
							PANEL 
							        
	oPanel := oWizard:GetPanel( 5 )

	@ 25, 30 SAY STR0017 OF oPanel SIZE 140, 8 PIXEL   //"Global"
	@ 40, 30 METER oMetGlob 	VAR nMetGlob ;
								TOTAL 100 ;
								SIZE 224,10 OF oPanel PIXEL UPDATE DESIGN ;
								BARCOLOR CLR_BLACK,CLR_WHITE ;
								COLOR CLR_WHITE,CLR_BLACK

	@ 65, 30 SAY STR0018 OF oPanel SIZE 140, 8 PIXEL   //"Parcial"
	@ 80, 30 METER oMetParc 	VAR nMetParc ;
								TOTAL 100000 ;
								SIZE 224,10 OF oPanel PIXEL UPDATE DESIGN ;
								BARCOLOR CLR_BLACK,CLR_WHITE ;
								COLOR CLR_WHITE,CLR_BLACK ;
							 	NOPERCENTAGE 
	
ACTIVATE WIZARD oWizard CENTER

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM007Pro ³ Autor ³ Ricardo Camargo       ³ Data ³ 15/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa inicial de processamento                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM007Pro()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVM007Pro()

Local cErro                                          
Local nUltEle
Local aTemp
Local cMenErro
Local nRet			:= 0 
Local aDados	 	:= {}
Local aOrigem	 	:= {}
Local aTmp		 	:= {}
Local aErros		:= {}
Local aTpCpo		:= {}
Local nLenDados 	:= 0
Local nLoop     	:= 0
Local cPath	    	:= GetSrvProfString( "Startpath", "" )
Local cArqTmp	 	:= substr( cArq, 1, at( ".", cArq ) - 1 ) + ".TMP"
Local cArqErro	 	:= substr( cArq, 1, at( ".", cArq ) - 1 ) + ".GAV"
Local nHandle	 	:= ""
Local cPosObserv	:= 0 // Posicao da observação do assunto, para atualização de memo virtual

Private cUseAlias := ""

Do Case

	Case nRadioArq == 1
		cUseAlias := "SA1"
	Case nRadioArq == 2
		cUseAlias := "SU5"
	Case nRadioArq == 3
		cUseAlias := "FSA"
	Case nRadioArq == 4
		cUseAlias := "FSC"
	Case nRadioArq == 5
		cUseAlias := "FSB"
	Case nRadioArq == 6
		cUseAlias := "CT1"
	
EndCase
                                     
//Ajusta a variável para conter apenas o nome do arquivo temporário.
aTemp 	:= GAVSTR2ARR( cArqTmp, "\" )
nUltEle := len( aTemp )

if ! nUltEle == 0 
	cArqTmp := aTemp[ nUltEle ]
endif

//Carregando o arquivo padrao em array de dados
CursorWait()
GVM007App(aDados, aOrigem, aErros, aTpCpo)
CursorArrow()

if Len(aErros) == 0 // Não existem erros de carga

	// Cria o arquivo para gravar as linhas com erro
	nHandle:=FCreate(cArqErro,0) 
	
	FWrite(nHandle,cCabec+CRLF) // Grava cabeçalho original 
	
	nLenDados := Len(aDados)

	// Inicializa reguas   
	
	oMetParc:SetTotal(nLenDados)
	oMetParc:Set(nLoop)
	CursorWait()     
	
	// Percorre o array e faz as chamadas à rotina de inclusão automática
	for nLoop := 1 to nLenDados
	
		lMsErroAuto := .F.
		
		aTmp := aClone(aDados[nLoop])                              		
                               
		// Verifica se existe o campo de observações de assunto. Só para importação de arquivos com cabeçalho
		nPosObserv	:= aScan(aTmp,{ |_x| _x[1]=="FSB_OBSERV"} ) 

		//Chama inclusão automática
		Do Case
		
			Case nRadioArq == 1 // Clientes
				MsExecAuto({|x,y| MATA030(x,y)}, aTmp,3)
				
			Case nRadioArq == 2 // Contatos
				MsExecAuto({|x,y| TMKA070(x,y)}, aTmp,3)			
				
			Case nRadioArq == 3 // Timekeepers
				MsExecAuto({|x,y| GAVA005(x,y)}, aTmp,3)
				
			Case nRadioArq == 4 // Contratos
				MsExecAuto({|x,y| GAVA009(x,y)}, aTmp,3)
				
			Case nRadioArq == 5 // Assuntos
				
				MsExecAuto({|x,y| GAVA008(x,y)}, aTmp,3)
				// Grava memo virtual			
				If !lMsErroAuto .and. nPosObserv != 0 .and. !Empty(aTmp[nPosObserv][2])
					MSMM( Nil ,TamSx3("FSB_OBSERV")[1] ,,aTmp[nPosObserv][2],1,,,"FSB","FSB_CODOBS","FTZ")			
				EndIf
				
			Case nRadioArq == 6 // Plano de Contas
				MsExecAuto({|x,y| CTBA020(x,y)}, aTmp,3)

		EndCase
		
		if lMsErroAuto
		
			MostraErro(cPath,cArqTMP) // Gera arquivo de Log
			
			aadd( aErros, MemoRead( cPath + cArqTmp ) ) // Adiciona arquivo de log no array de erros 
			
			FWrite(nHandle,aOrigem[nLoop]+CRLF) // Grava linha original com erro
			
			nRet ++
															
		endif          
		
		oMetParc:Set(nLoop)
		
	next nLoop                               
	
	// Fecha arquivo das linhas originais com erro
	FClose(nHandle)  
	
	// Apaga se existe arquivo temporário de Log e apaga
	if File( cPath + cArqTmp )   
	
		FErase( cPath + cArqTmp )
		
	endif  
	
else                    

	cArqErro := cArq 
  
	nRet := -1
	
endif               

CursorArrow()
oMetGlob:Set(66)
oMetParc:Set(0)
	
// Verifica se houve erro, e emite relatório em caso positivo
if ! nRet == 0
	
	do case 
		case nRet == -1
			cMenErro	:= STR0019 // Foram detectados erros na estrutura do arquivo a importar
		
		case nRet == nLenDados
			cMenErro	:= STR0020 // Por haver inconsistências no arquivo, nenhum assunto foi importado.
		
		otherwise
			cMenErro	:= STR0021 // Alguns registros foram importados, mas outros apresentaram inconsistências.
	end case
	
	MsgAlert( cMenErro + STR0028 ) // Verifique o relatório a seguir.

	GVM007Rel( cArqErro, aErros ) // Emite relatório de erros
	
else

	MsgAlert(STR0029) // Todos os assuntos foram importados com sucesso.

	// Apaga se existe arquivo .GAV só com cabeçalho
	if File(cPath+cArqErro)   
	
		FErase(cPath+cArqErro)
		
	endif  	
	

endif

oMetGlob:Set( 100 )
SysRefresh()                   

Return nRet == 0

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM007App ³ Autor ³ Ricardo Camargo       ³ Data ³ 15/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de append dos registros do arquivo padrao         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM007App()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVM007App( aDados, aOrigem, aErros, aTpCpo)

Local cLinha	:= ""
Local nRecno	:= 0      
Local aCabec	:= {}  
Local aTemp		:= {}                     
Local aLinha	:= {}               
Local nCont		:= 0
Local nx
Local lReto := .f.

FT_FUSE(cArq)

Begin Sequence //RECUPERADO: NAO ESTA NO RPO DEMAREST

	if "CSV" $ Upper(cArq)
	
		oMetParc:SetTotal(FT_FLASTREC()) // Seta limite da regua
		
		oMetParc:Set(nRecno++) // Inicializa regua
		
		FT_FGOTOP()      
		
		if nLinCabec == 2 // Tem linha de cabeçalho
		
			cLinha := FT_FREADLN()             
			
			cCabec := cLinha // Guarda cabeçalho para geração de arquivo de inconsistencias
			
			aLinha := GAVSTR2ARR(cLinha,cDelim)
			
			aCabec := aClone(aLinha)
			
			For nx := 1 to Len(aCabec)
				If Empty(aCabec[nx])	
//					MessageDlg("Voce escolheu a opcao considera linha de cabecalho e existe(m) campo(s) nao informado(s) no cabecalho do arquivo. ")
					aadd(aErros,"Voce escolheu a opcao considera 'Linha de Cabecalho' e existe(m) campo(s)" + CRLF + "nao informado(s) no cabecalho do arquivo. " + "Posicao: "+Alltrim(Str(nx)) + CRLF)
					lReto := .f.
				Endif		
			Next nx
			/*
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se todos os campos do cabeçalho existem no SX3³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			*/
            If lReto
			SX3->(DbSetOrder(2))
			
			aEval(aCabec,{|x| if(!SX3->(DbSeek(x)), ; // Se não encontrou o campo
									aadd(aErros,STR0014 + x + CRLF), ; // Adiciona campo aos erros
									aadd(aTpCpo,SX3->X3_TIPO))}) // Se não , alimenta array de tipos de campo de cabeçalho
				
			if Len(aErros) == 0 // Se não houve erros
			
				FT_FSKIP()
				
			else // Aborta a execução da importação
			
				oMetParc:Set( 100 )
	
				Break
				
			endif           
			Endif
		else // Não tem linha de cabeçalho, vai montar de acordo com SX3
		
			SX3->(DbSetOrder(1))
			
			SX3->(DbSeek(cUseAlias))
			
			SX3->(DbEval({|| aadd(aCabec,SX3->X3_CAMPO),; // Adiciona nome do campo no cabeçalho
						        aadd(aTpCpo,SX3->X3_TIPO)}, ;  // Adiciona tipo de campo do cabeçalho
							 {|| !empty(SX3->X3_OBRIGAT)}, ; // Para todos os campos obrigatórios
							 {|| SX3->X3_ARQUIVO == cUseAlias}, ; // Do arquivo de assuntos
							 Nil, Nil, .T.))
			
		endif
		If lReto
		While !FT_FEOF() 
		
			cLinha := FT_FREADLN() // Lê linha do arquivo texto
			
			aLinha := GAVSTR2ARR(cLinha,cDelim) // Separa a linha e carrega array com os campos
			
			if Len(aLinha) == Len(aCabec)
			
				aEval(aTpCpo,{ |x,y| if(x=="D",aLinha[y]:=ctod(aLinha[y]),nil) })
				aEval(aTpCpo,{ |x,y| if(x=="N",aLinha[y]:=val(aLinha[y]),nil) })

				aadd(aOrigem,cLinha) // Guarda linha completa original para utilização da geração de arquivo de erros
			
				aTemp	 := {}
			
				aEval(aCabec,{ |x,y| aadd(aTemp,{ x, aLinha[y], NIL})}) // Cria Vetor com estrutura para MsExecAuto
			
				aadd(aDados,aTemp) // Guarda vetor em array com todos os registros importados
				
			else
			
				aadd(aErros,STR0015 + strzero(nRecno+1,6)+CRLF) // Adiciona linha aos erros
			
			endif
			
			oMetParc:Set(nRecno++) // Atualiza regua
			
			FT_FSKIP()
			
		Enddo
		Endif
	else
	
	//	append from &cArq SDF
	
	endif
	
End Sequence //RECUPERADO: NAO ESTA NO RPO DEMAREST

FT_FUSE()

oMetGlob:Set( 33 )

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM007Rel º Autor ³ Alexandre B. Silva º Data ³  21/12/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Geração de Relatório de Erros de Importação                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVM0007                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GVM007Rel(cArq,aErros)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1       := STR0030 // "Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := STR0031 // "de erros na importação de assuntos."
Local cDesc3       := STR0032 // "Importação de Assuntos - Relatório de Erros"
Local cPict        := ""
Local titulo       := STR0032  // "Importação de Assuntos - Relatório de Erros"
Local nLin         := 80

Local Cabec1       := STR0033 + cArq // "Verifique arquivo "
Local Cabec2       := ""
Local imprime      := .T.
Local aOrd := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 255
Private tamanho      := "P"
Private nomeprog     := "GVM007Rel" 
Private nTipo        := 18
Private aReturn      := { STR0034, 1, STR0035, 2, 2, 1, "", 1} // "Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbcont     	 := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "GVM007Rel" 

Private cString 	 := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin,aErros) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ Alexandre B. Silva º Data ³  21/12/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin,aErros)

Local nLoop
Local nLenErro := Len(aErros)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(nLenErro)

for nLoop := 1 to nLenErro
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If lAbortPrint
      @nLin,00 PSAY STR0036 // "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Impressao do cabecalho do relatorio. . .                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If nLin > 56
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif

  	@ nLin,01 psay aErros[nLoop]
   	
	if ".GAV" $ Cabec1
	
		nLin := 80
		
	else

	   nLin := nLin + 1 // Avanca a linha de impressao
	   
	endif
	   
   IncRegua()
	   
next nLoop

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return  NIL                             
