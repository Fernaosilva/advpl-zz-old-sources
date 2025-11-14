#INCLUDE "PROTHEUS.CH"
#INCLUDE "MATA177.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdCom04  ³ Autor ³Emerson Rony 	        ³ Data ³24/06/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao do dicionario para modulo Central de Compras   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCOM	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdCom04() //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
                                    
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(OemToAnsi("Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"), OemToAnsi("Atenção"))
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi("Atualização do Dicionário")

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| ComProc(@lEnd)},OemToAnsi("Processando"),OemToAnsi("Aguarde , processando preparação dos arquivos"),.F.) , Final(OemToAnsi("Atualização efetuada!"))),oMainWnd:End())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ComProc   ³ Autor ³Emerson Rony Oliveira  ³ Data ³23/06/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ComProc(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc(OemToAnsi("Verificando integridade dos dicionários...."))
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
			RpcSetType(3) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 04 //SIGACOM
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			ProcRegua(8)  
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o arquivo de Help (Sigahlp.hlp) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi('Atualizando arquivo de Help (sigahlp.hlp)...'))
			cTexto += ComAtuHlp()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o arquivo de perguntas (SX1) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi('Atualizando arquivo de Perguntas (SX1)...'))
			cTexto += ComAtuSX1()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX2) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi('Analisando Dicionario de Dados (SX2)...'))
			cTexto += ComAtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX3) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi("Analisando Dicionario de Dados (SX3)..."))
			cTexto += ComAtuSX3()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza Consulta Padrao (SXB) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Atualizando Consultas Padroes (SXB)...")
			cTexto += ComAtuSXB()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices (SIX) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi("Analisando arquivos de índices (SIX). ")+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME) 
			cTexto += ComAtuSIX()
			
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(OemToAnsi("Atualizando estruturas. Aguarde... [")+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf			
		Next nI 
		   
		If lOpen
			
			cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,;
					MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	

Return(.T.)
           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ComAtuHlp  ³Autor ³Emerson Rony Oliveira ³ Data ³ 23/06/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Ajusta Help's da Rotina                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ComAtuHlp()
PutHelp( 'PMATA17701',	{STR0092, STR0093}, {}, {}, .F. ) //--"Não existem itens para os parâmetros    "#"informados."
PutHelp( 'PMATA17702',	{STR0094, STR0095, STR0096}, {}, {}, .F. ) //--"Para a opção de DISTRIBUIÇÃO, é         "#"necessário a seleção de uma filial    "#"centralizadora"
PutHelp( 'PMATA17703',	{STR0097}, {}, {}, .F. ) //--"Digite a filial centralizadora"
PutHelp( 'PMATA17704',	{STR0098, STR0099}, {}, {}, .F. ) //--"A filial centralizadora informada não   "#"existe!"
PutHelp( 'PMATA17705',	{STR0100, STR0101}, {}, {}, .F. ) //--"O cálculo informado no paramêtro        "#"'Número do Cálculo' não existe!"
PutHelp( 'PMATA17706',	{STR0102, STR0103, STR0104}, {}, {}, .F. ) //--"A Filial Centralizadora informada não   "#"pode ser marcada para realização do   "#"calculo das necessidades"

Return "Arquivo de Help (sigahlp.hlp) atualizado"+CHR(13)+CHR(10)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ComAtuSx1 ³ Autor ³ Emerson Rony Oliveira ³ Data ³23/06/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Adicionar help de campo                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ComAtuSx1()
Local cPerg    := "MTA177"
Local aHelpPor :={}
Local aHelpEng :={}
Local aHelpSpa :={}

//-- mv_par1 --
PutSx1( cPerg, "01", STR0105, " ", " ", "MV_CH01" , "C", 2,0,0,"C","","",,,"mv_par01",STR0106,,,,STR0107 )						//--"Gerar"#Compras"#"Distribuicao"
aHelpPor := {'Gera compras (reposição comprando ', 'materiais) ou distribuição (reposição ',;
             'considerando somente saldo em estoque ', 'da filial centralizadora). ',;
             'Não deve permitir selecionar a opção de ', 'distribuição sem que haja uma filial ',;
             'centralizadora.', 'Importante: Ao utilizar a opção ', '"Distribuição" é obrigatória a seleção ',;
             'da geração de documento de previsão de ', 'entrada (pergunta 3), previsão de saída ',;
             '(pergunta 5) ou ambos.', ''}
aHelpSpa :=	{''}
aHelpEng := {''}
PutSX1Help("P.MTA17701.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par2 --
PutSx1( cPerg, "02", STR0108, " ", " ", "MV_CH02" , "C", 2,0,0,"C","","",,,"mv_par02",STR0109,,,,STR0110 )						//"Tipo Documento"#"Solicit. compra"#"Pedido compra"
aHelpPor := {'Tipo de documento a ser gerado: ', 'Solicitação de Compras ou Pedido de ',;
             'Compras (quando a pergunta anterior for', '"Gera Compras"). Se a opção ',;
             'selecionada for "Pedido de Compras"', 'gera pedido para o primeiro fornecedor',;
             'encontrado na amarração de ', 'produto X fornecedor.', ''}
aHelpSpa :=	{''}
aHelpEng := {''}
PutSX1Help("P.MTA17702.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par3 --
PutSx1( cPerg, "03", STR0111, " ", " ", "MV_CH03" , "C", 2,0,0,"C","","",,,"mv_par03",STR0112,,,,STR0113 )						//--Doc Prev Entr na Origem#"SIM"#"NAO"
aHelpPor := {'Gera documento de previsão de entrada ', 'nas filiais que originaram as ',;
             'necessidades. ', 'Esta pergunta só deve ser considerada ',;
             'quando existir uma filial ', 'centralizadora.', ''}
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17703.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par4 --
PutSx1( cPerg, "04", STR0114, " ", " ", "MV_CH04" , "C", 2,0,0,"C","","",,,"mv_par04",STR0115,,,,STR0116 )						//--"Tipo Documento"#"Solicit. compra"#"Pedido compra"
aHelpPor := {'Tipo de documento a ser gerado: ', 'Solicitação de Compras ou Pedido de ',;
             'Compras (quando a pergunta anterior for ', 'Sim). Esta pergunta só deve ser ',;
             'considerada quando existir uma filial ', 'centralizadora.', ''}
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17704.",aHelpPor,aHelpEng,aHelpSpa)
            

//-- mv_par5 --
PutSx1( cPerg, "05", STR0117, " ", " ", "MV_CH05" , "C", 2,0,0,"C","","",,,"mv_par05",STR0112,,,,STR0113 )						//--"Doc Prev Saida na Central"#
aHelpPor := {'Gera documento de previsão de saída na', 'filial centralizadora. ',;
             'Esta pergunta só deve ser considerada ', 'quando existir uma filial ',;
             'centralizadora.', ''}
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17705.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par6 --
PutSx1( cPerg, "06", STR0137, " ", " ", "MV_CH06" , "C", 2,0,0,"C","","",,,"mv_par06",STR0118,,,,STR0119,,,STR0120,,,STR0121)	//--"Tipo Calc Necess"#"Tipo 1"#"Tipo 2"#"Tipo 3"#"Tipo 4"
aHelpPor := {'Tipo de calculo para necessidade:', 'Tipo 1: (Estoque Máximo - Estoque Atual)',;
             ' + (Média de vendas dos períodos X', ' Número de períodos)',;
             'Tipo 2: Estoque Máximo - Estoque Atual', 'Tipo 3: Ponto de Pedido (padrão rotina ',;
             'ponto de pedido)', 'Tipo 4: Fórmula própria', ''}
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17706.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par7 --
PutSx1( cPerg, "07", STR0122, " ", " ", "MV_CH07" , "C", TamSX3("M4_CODIGO")[1],0,0,"G","","SM4",,,"mv_par07")					//--"Formula"
aHelpPor := {'Código da fórmula para cálculo (quando ', 'a pergunta anterior for selecionada ',;
             'como "Tipo 4").', ''}
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17707.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par8 --
PutSx1( cPerg, "08", STR0123, " ", " ", "MV_CH08" , "N", 3,0,0,"G","","",,,"mv_par08")											//--"Numero periodos"
aHelpPor := {'Número de períodos de vendas para ', 'análise (quando a pergunta ',;
             '"Tipo Calc Necess" for selecionada como ', '"Tipo 1").', ''}
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17708.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par9 --
PutSx1( cPerg, "09", STR0124, " ", " ", "MV_CH09" , "C", 2,0,0,"C","","",,,"mv_par09",STR0125,,,,STR0126,,,STR0127)				//--"Tipo Periodo"#"Dias"#"Semanas"#"Meses"
aHelpPor := {'Tipo de períodos para análise: ', '- Dias ', '- Semanas ou ', '- Meses', ''}
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17709.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par10 --
PutSx1( cPerg, "10", STR0128, " ", " ", "MV_CH10" , "N", 3,0,0,"G","","",,,"mv_par10",,,,,,,,,,,,,,,,,,,,)						//--"Periodos Projecao"
aHelpPor := {'Número de períodos para projeção ', '(quando a pergunta "Tipo Calc Necess"',;
             'for selecionada como "Tipo 1").', ''}
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17710.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par11 --
PutSx1( cPerg, "11", STR0129, " ", " ", "MV_CH11" , "C", TamSX3("B1_LOCPAD")[1],0,0,"G","","",,,"mv_par11")						//--"Armazem De"
aHelpPor := {'Valor inicial da faixa de armazéns a ', 'serem considerados para cálculo do ',;
             'estoque disponível.', ''}
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17711.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par12 --
PutSx1( cPerg, "12", STR0130, " ", " ", "MV_CH12" , "C", TamSX3("B1_LOCPAD")[1],0,0,"G","","",,,"mv_par12")						//--"Armazem Ate"
aHelpPor := {'Valor final da faixa de armazéns a ', 'serem considerados para calculo do ',;
             'estoque disponível.', ''}
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17712.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par13 --
PutSx1( cPerg, "13", STR0131, " ", " ", "MV_CH13" , "C", 2,0,0,"C","","",,,"mv_par13",STR0112,,,,STR0113)							//--"Amarracao Prod X Forn"#"SIM"#"NAO"
aHelpPor := {'Filtra produtos pela amarração ', 'produto X fornecedor.', ''}
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17713.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par14 --
PutSx1( cPerg, "14", STR0132, " ", " ", "MV_CH14" , "C", TamSX3("A2_COD")[1],0,0,"G","","SA2",,,"mv_par14")						//--"Fornecedor De"
aHelpPor := {'Valor inicial da faixa de fornecedores ', 'a serem considerados para apresentação ',;
             'de produtos quando a pergunta ', '"Amarracao Prod X Forn" for Sim.', ''}
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17714.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par15 --
PutSx1( cPerg, "15", STR0133, " ", " ", "MV_CH15" , "C", TamSX3("A2_COD")[1],0,0,"G","","SA2",,,"mv_par15")						//--"Fornecedor Ate"
aHelpPor := {'Valor final da faixa de fornecedores ', 'a serem considerados para apresentação ',;
             'de produtos quando a pergunta ', '"Amarracao Prod X Forn" for Sim.', ''}
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17715.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par16 --
PutSx1( cPerg, "16", STR0134, " ", " ", "MV_CH16" , "C", TamSX3("AIE_NUM")[1],0,0,"G","","AIE",,,"mv_par16")						//--"Numero do Calculo"
aHelpPor := {'Número do cálculo a ser considerado.', 'Quando preenchido lê e apresenta as ',;
             'informações de um cálculo já realizado ', 'e não efetua nenhum cálculo novo.', ''}             
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17716.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par17 --
PutSx1( cPerg, "17", STR0135, " ", " ", "MV_CH17" , "C", 2,0,0,"C","","",,,"mv_par17",STR0118,,,,STR0119,,,STR0120)				//--"Preco para Compra"#"Tipo 1#"Tipo 2#"Tipo 3
aHelpPor := {'Preço para compra. Quando a pergunta ', '"Gerar" estiver selecionada com a opção ',;
             '"Gera Compras" e a pergunta ', '"Tipo Documento" estiver selecionada ',;
             'com a opção "Pedido de Compras" deve ', 'permitir selecionar um dos tipos de ',;
             'preço abaixo:', 'Tipo 1: Último preço de compras', 'Tipo 2: Tabela de preço informada',;
             'Tipo 3: Custo standard', ''}
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17717.",aHelpPor,aHelpEng,aHelpSpa)


//-- mv_par18 --
PutSx1( cPerg, "18", STR0136, " ", " ", "MV_CH18" , "C", TamSX3("DA0_CODTAB")[1],0,0,"G","","DA0",,,"mv_par18")					//--"Cod Tabela Preco"
aHelpPor := {'Código da tabela de preço (quando a ', 'pergunta "Preco para Compra" estiver ',;
             'selecionada com "Tipo 2").', ''}
aHelpSpa := {''}
aHelpEng := {''}
PutSX1Help("P.MTA17718.",aHelpPor,aHelpEng,aHelpSpa)

Return "Dicionario (SX1) atualizado"+CHR(13)+CHR(10)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ComAtuSXB  ³ Autor ³ Emerson Rony Oliveira³ Data ³23/06/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajustar dicionario de dados "SXB"                           ³±±
±±³          ³Contem nomes de campos inexistentes na consulta padrao "AIE"³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ComAtuSXB()
Local aArea    := GetArea()
Local aAreaSXB := SXB->(GetArea())
Local nTamSXB  := Len(SXB->XB_ALIAS)

dbSelectArea("SXB")
dbSetOrder(1)
If dbSeek(PADR("AIE",nTamSXB)+"40105") .And. SXB->XB_CONTEM # "AIE_CODPRO"
  RecLock("SXB",.F.)
	SXB->XB_DESCRI  := "Produto"
	SXB->XB_DESCSPA := "Producto"
	SXB->XB_DESCENG := "Product"	
	SXB->XB_CONTEM  := "AIE_CODPRO"
	MsUnlock()
Endif

If dbSeek(PADR("AIE",nTamSXB)+"40106") .And. SXB->XB_CONTEM # "AIE_DTCALC"
	RecLock("SXB",.F.)
	SXB->XB_DESCRI  := "Dt. Calculo"
	SXB->XB_DESCSPA := "Fch Calculo"
	SXB->XB_DESCENG := "Calc. Date"
	SXB->XB_CONTEM  := "AIE_DTCALC"
	MsUnlock()
Endif

RestArea(aAreaSXB)
RestArea(aArea)

Return "Dicionario (SXB) atualizado"+CHR(13)+CHR(10)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ComAtuSX2 ³ Autor ³Emerson Rony Oliveira  ³ Data ³23/06/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento de atualizacao do SX2 - Tabelas    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ComAtuSX2()
Local aArea    := GetArea()
Local aAreaSX2 := SX2->(GetArea())
Local nTamSX2  := Len(SX2->X2_CHAVE)
Local cIndice  := "AIE_FILIAL+AIE_NUM+AIE_FILNEC+AIE_CODPRO"

dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek(PadR("AIE", nTamSX2)) .And. SX2->X2_UNICO # cIndice
  RecLock("SX2",.F.)
	SX2->X2_UNICO  := cIndice
	MsUnlock()
Endif

RestArea(aAreaSX2)
RestArea(aArea)

Return "Dicionario (SX2) atualizado"+CHR(13)+CHR(10)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ComAtuSX3 ³ Autor ³Emerson Rony Oliveira  ³ Data ³23/06/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento de atualizacao do SX3 - Campos     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ComAtuSX3()
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := ''
Local cReserv        := ''
Local cUsado         := ''
Local nI             := 0
Local lRet			     := .T.

aEstrut:= { "X3_ARQUIVO"	,"X3_ORDEM"  	,"X3_CAMPO"  	,"X3_TIPO"   	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO" 	,"X3_TITSPA" 	,"X3_TITENG" 	,;
			"X3_DESCRIC"	,"X3_DESCSPA"	,"X3_DESCENG"	,"X3_PICTURE"	,"X3_VALID"  	,"X3_USADO"  	,"X3_RELACAO"	,"X3_F3"     	,"X3_NIVEL"  	,;
			"X3_RESERV" 	,"X3_CHECK"  	,"X3_TRIGGER"	,"X3_PROPRI" 	,"X3_BROWSE" 	,"X3_VISUAL" 	,"X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,;
			"X3_CBOX"   	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"   	,"X3_INIBRW" 	,"X3_GRPSXG" 	,"X3_FOLDER"	, "X3_PYME"	}


dbSelectArea("SX3")
SX3->(DbSetOrder(2))

//--Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek("B1_GRUPO")) 
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next
EndIf
       
// O campo AIE_EMAX já existe no dicionário de dados SX3
// deve-se apenas atualiza-lo para ser REAL
If lRet
	Aadd(aSX3,{	"AIE",;					      //Arquivo
							"07",;						    //Ordem
							"AIE_EMAX",;				  //Campo
							"N",;						      //Tipo
							12,;		 			   	    //Tamanho
							2,;							      //Decimal
							"Estoq Maximo",;			//Titulo
							"Stock Maximo",;  		//Titulo SPA
							"Max. Stock",;			  //Titulo ENG
							"Estoque Maximo",;		//Descricao
							"Stock Maximo",;			//Descricao SPA
							"Maximum Stock",;			//Descricao ENG
							"@E 999,999,999.99",;	//Picture
							"Positivo()",;	      //VALID
							cUsado,;					    //USADO
							"",;						      //RELACAO
							"",;						      //F3
							1,;							      //NIVEL
							cReserv,;					    //RESERV
							"",;						      //CHECK
							"",;					        //TRIGGER
							"",;						      //PROPRI
							"N",;						      //BROWSE
							"V",;						      //VISUAL
							"",;						      //CONTEXT <-- estava setado para "V" (VIRTUAL)
							"",;						      //OBRIGAT
							"",;						      //VLDUSER
							"",;						      //CBOX
							"",;						      //CBOX SPA
							"",;						      //CBOX ENG
							"",;						      //PICTVAR
							"",;					        //WHEN
							"",;					        //INIBRW
							"",;						      //SXG
							"",;						      //FOLDER			
							"N"})						      //PYME
EndIf

ProcRegua(Len(aSX3))

SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If dbSeek(aSX3[i,3])
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.F.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Dados...") //
		Endif
	EndIf
Next i

If lSX3
	cTexto := "Dicionario (SX3) atualizado. Tabelas modificadas: "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ComAtuSIX ³ Autor ³Emerson Rony Oliveira  ³ Data ³23/06/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ComAtuSIX()
Local aArea    := GetArea()
Local aAreaSIX := SIX->(GetArea())
Local nTamSIX  := Len(SIX->INDICE)
Local cIndice  := "AIE_FILIAL+AIE_NUM+AIE_FILNEC+AIE_CODPRO"

dbSelectArea("SIX")
dbSetOrder(1)
If dbSeek(PadR("AIE", nTamSIX)+"1") .And. SIX->CHAVE # cIndice
  RecLock("SIX",.F.)
	SIX->CHAVE     := cIndice
	SIX->DESCRICAO := "Filial + Nr. Calculo + Filial Nec. + Produto"
	SIX->DESCSPA   := "Sucursal + Nº Calculo + Sucursal Nec + Producto"
	SIX->DESCENG   := "Branch + Calc. Nbr. + Need Branch + Product"	
	MsUnlock()
Endif

RestArea(aAreaSIX)
RestArea(aArea)

Return "Dicionario (SIX) atualizado"+CHR(13)+CHR(10)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Emerson Rony Oliveira ³ Data ³23/06/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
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
