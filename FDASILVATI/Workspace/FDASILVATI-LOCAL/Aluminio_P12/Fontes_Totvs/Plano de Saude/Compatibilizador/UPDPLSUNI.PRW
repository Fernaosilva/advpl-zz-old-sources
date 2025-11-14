#INCLUDE "protheus.ch" 
#INCLUDE "TOPCONN.CH"          

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDPL_06  º Autor ³Clayton Santana      º Data ³  21/03/08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ COMPATIBILIZADOR             	                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Projeto Logico 06     | MODULO: PLS                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function UPDPLSUNI()
	                       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}
Local aButtons    := {}
Local aRecnoSM0	  := {}   
Local lOpen       := .F.
Private nModulo   := 33 //SIGAPLS
Private cMessage
Private cAliasAlt := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd 
Private cCadastro := "Compatibilizador de Atualizações MP 11.5"
Private cCompat   := "UPDPLSUNI"
Private cFnc      := "M12_SAUDE2: 001655
Private cRef      := "Atualização dos dicionários do Protheus 11.5"
__cInternet       := ""
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays," Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")
aadd(aSays," e demais ajustes referentes ao Requisito SAUDE066D")
aadd(aSays," Referência: " + cRef)
aadd(aSays," Atenção:")
aadd(aSays," Esta rotina deve ser utilizada em modo exclusivo ")
aadd(aSays," Efetuar backup dos dicionários e do banco de dados previamente ")
//aadd(aSays,"   - Criar Menu em: Atualizacoes -> Localidade -> Cep X Esquina (Rotina: U_PLSA320A) ") 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 250 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa calculo                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?", {"Sim","Não"}) == 1
        Processa({||UpdEmp(aRecnoSM0,lOpen)},"Processando","Aguarde, processando preparação dos arquivos",.F.)
        Final("Processamento concluido com sucesso !")
    Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PlsProc  ³ Autor ³ Angelo Sperandio      ³ Data ³ 02/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProcATU(lEnd,aRecnoSM0,lOpen)//PLSProc(lEnd)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= "Arquivos Texto" + " (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa regua de processamento                                          |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre tabela SM0-Empresas em modo exclusivo                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
		cTexto += "Grupo Empresa: " + aRecnoSM0[nI][2]

		ProcRegua(8)


		If  SM0->M0_CODIGO <> cCodigo   //Só irá executar manutenção no SX se For Grupo Empresas Diferentes

			Begin Transaction

				IncProc("Analisando Dicionario de Perguntas...")
				cTexto += PLSAtuSX1()   

				IncProc("Atualizando Dicionário de Tabelas - SX2")
				cTexto += PLSAtuSX2()  

				IncProc("Atualizando Dicionário de de Dados - SX3")
				cTexto += PLSAtuSX3()
                
				IncProc("Atualizando Dicionário de parâmetros - SX6")
				cTexto += PLSAtuSX6()
                                             
				IncProc("Atualizando Dicionário de Consultas - SXB")
				cTexto += PlsAtuSXB()

			End Transaction

			cCodigo := SM0->M0_CODIGO
		Endif

		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc("Dicionario" +"["+aArqUpd[nx]+"]")
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : " + aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela." ,{"Continuar"},2)
				cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : " +aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX

		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI

	If lOpen

		cTexto := "Log da atualizacao " + CHR(13) + CHR(10) + cTexto

		If !lSel
			cTexto+= "Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)

		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE "Atualizador "+" ["+cFnc+"]"+" Atualizacao concluida."  From 3,0 to 340,417 PIXEL
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER

	EndIf

EndIf
Return(Nil)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PlsAtuSX1³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PlsAtuSX1()
Local aSX1    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local cTexto  := ''
Local nTamSX1 := 0

aEstrut:= {"X1_GRUPO", "X1_ORDEM", "X1_PERGUNT", "X1_PERSPA", "X1_PERENG", "X1_VARIAVL", "X1_TIPO","X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL",;
"X1_GSC", "X1_VALID", "X1_VAR01", "X1_DEF01", "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01", "X1_VAR02", "X1_DEF02", "X1_DEFSPA2",;
"X1_DEFENG2", "X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4",;
"X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"}

dbSelectArea("SX1")
SX1->(DbSetOrder(1))//X1_GRUPO+X1_ORDEM
nTamSX1:= Len(SX1->X1_GRUPO)

aAdd(aSX1,{"PLR163"					, ; //X1_GRUPO
"07"								, ; //X1_ORDEM
"Codigo Prestador de"				, ; //X1_PERGUNT
"Codigo Prestador de"				, ; //X1_PERSPA
"Codigo Prestador de"				, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += Chr(13) + Chr(10)+("Alterada a pergunta 07 do grupo PLSR163") + Chr(13) + Chr(10)

aAdd(aSX1,{"PLR163"					, ; //X1_GRUPO
"08"								, ; //X1_ORDEM
"Codigo Prestador ate"				, ; //X1_PERGUNT
"Codigo Prestador ate"				, ; //X1_PERSPA
"Codigo Prestador ate"				, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += ("Alterada a pergunta 08 do grupo PLSR163") + Chr(13) + Chr(10)

aAdd(aSX1,{"PLR164"					, ; //X1_GRUPO
"07"								, ; //X1_ORDEM
"Prestador de"						, ; //X1_PERGUNT
"Prestador de"						, ; //X1_PERSPA
"Prestador de"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += ("Alterada a pergunta 07 do grupo PLSR164") + Chr(13) + Chr(10)

aAdd(aSX1,{"PLR164"					, ; //X1_GRUPO
"08"								, ; //X1_ORDEM
"Prestador ate"			   			, ; //X1_PERGUNT
"Prestador ate"			 			, ; //X1_PERSPA
"Prestador ate"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += ("Alterada a pergunta 08 do grupo PLSR164") + Chr(13) + Chr(10)

aAdd(aSX1,{"PLR270"							, ; //X1_GRUPO
"01"								, ; //X1_ORDEM
"Grupos Prestadores"				, ; //X1_PERGUNT
"Grupos Prestadores"				, ; //X1_PERSPA
"Grupos Prestadores"				, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += ("Alterada a pergunta 01 do grupo PLR270") + Chr(13) + Chr(10)

aAdd(aSX1,{"PLR310"					, ; //X1_GRUPO
"07"								, ; //X1_ORDEM
"Grupos Prestadores"				, ; //X1_PERGUNT
"Grupos Prestadores"				, ; //X1_PERSPA
"Grupos Prestadores"				, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += ("Alterada a pergunta 07 do grupo PLR310") + Chr(13) + Chr(10)

aAdd(aSX1,{"PLR620"					, ; //X1_GRUPO
"03"								, ; //X1_ORDEM
"Prestador de"						, ; //X1_PERGUNT
"Prestador de"						, ; //X1_PERSPA
"Prestador de"		 				, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += ("Alterada a pergunta 03 do grupo PLR620") + Chr(13) + Chr(10)

aAdd(aSX1,{"PLR620"					, ; //X1_GRUPO
"04"								, ; //X1_ORDEM
"Prestador ate"						, ; //X1_PERGUNT
"Prestador ate"						, ; //X1_PERSPA
"Prestador ate"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += ("Alterada a pergunta 04 do grupo PLR620") + Chr(13) + Chr(10)

aAdd(aSX1,{"PLR730"					, ; //X1_GRUPO
"08"								, ; //X1_ORDEM
"Prestador de"						, ; //X1_PERGUNT
"Prestador de"						, ; //X1_PERSPA
"Prestador de"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += ("Alterada a pergunta 08 do grupo PLR730") + Chr(13) + Chr(10)

aAdd(aSX1,{"PLR730"					, ; //X1_GRUPO
"09"								, ; //X1_ORDEM
"Prestador ate"						, ; //X1_PERGUNT
"Prestador ate"						, ; //X1_PERSPA
"Prestador ate"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += ("Alterada a pergunta 09 do grupo PLR730") + Chr(13) + Chr(10)

aAdd(aSX1,{"PLR811"					, ; //X1_GRUPO
"05"								, ; //X1_ORDEM
"Prestador de"						, ; //X1_PERGUNT
"Prestador de"						, ; //X1_PERSPA
"Prestador de"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += ("Alterada a pergunta 05 do grupo PLR811") + Chr(13) + Chr(10)

aAdd(aSX1,{"PLR811"					, ; //X1_GRUPO
"06"								, ; //X1_ORDEM
"Prestador ate"						, ; //X1_PERGUNT
"Prestador ate"						, ; //X1_PERSPA
"Prestador ate"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += ("Alterada a pergunta 06 do grupo PLR811") + Chr(13) + Chr(10)
//	ElseIf SX1->( MsSeek( xFilial("SX1")+"PLR815    " + "09"))
aAdd(aSX1,{"PLR815"					, ; //X1_GRUPO
"09"								, ; //X1_ORDEM
"Prestador de"						, ; //X1_PERGUNT
"Prestador de"						, ; //X1_PERSPA
"Prestador de"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += ("Alterada a pergunta 09 do grupo PLR815") + Chr(13) + Chr(10)

aAdd(aSX1,{"PLR815"					, ; //X1_GRUPO
"10"								, ; //X1_ORDEM
"Prestador ate"		   				, ; //X1_PERGUNT
"Prestador ate"		  				, ; //X1_PERSPA
"Prestador ate"		   				, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL

cTexto  += ("Alterada a pergunta 10 do grupo PLR815") + Chr(13) + Chr(10)
//	ElseIf SX1->( MsSeek( xFilial("SX1")+"PLR817    " + "05"))
aAdd(aSX1,{"PLR817"					, ; //X1_GRUPO
"05"								, ; //X1_ORDEM
"Prestador de"						, ; //X1_PERGUNT
"Prestador de"						, ; //X1_PERSPA
"Prestador de"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL

cTexto  += ("Alterada a pergunta 05 do grupo PLR817") + Chr(13) + Chr(10)
//	ElseIf SX1->( MsSeek( xFilial("SX1")+"PLR817    " + "06"))
aAdd(aSX1,{"PLR817"					, ; //X1_GRUPO
"06"								, ; //X1_ORDEM
"Prestador ate"						, ; //X1_PERGUNT
"Prestador ate"						, ; //X1_PERSPA
"Prestador ate"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL

cTexto  += ("Alterada a pergunta 06 do grupo PLR817") + Chr(13) + Chr(10)
//	ElseIf SX1->( MsSeek( xFilial("SX1")+"PLSR10    " + "05"))
aAdd(aSX1,{"PLSR10"					, ; //X1_GRUPO
"05"								, ; //X1_ORDEM
"Prestador de"						, ; //X1_PERGUNT
"Prestador de"						, ; //X1_PERSPA
"Prestador de"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL

cTexto  += ("Alterada a pergunta 05 do grupo PLSR10") + Chr(13) + Chr(10)
//	ElseIf SX1->( MsSeek( xFilial("SX1")+"PLSR10    " + "06"))
aAdd(aSX1,{"PLSR10"					, ; //X1_GRUPO
"06"								, ; //X1_ORDEM
"Prestador ate"						, ; //X1_PERGUNT
"Prestador ate"						, ; //X1_PERSPA
"Prestador ate"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL

cTexto  += ("Alterada a pergunta 06 do grupo PLSR10") + Chr(13) + Chr(10)
//	ElseIf SX1->( MsSeek( xFilial("SX1")+"PLSR15    " + "05"))
aAdd(aSX1,{"PLSR15"					, ; //X1_GRUPO
"05"								, ; //X1_ORDEM
"Prestador de"						, ; //X1_PERGUNT
"Prestador de"						, ; //X1_PERSPA
"Prestador de"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL

cTexto  += ("Alterada a pergunta 05 do grupo PLSR15") + Chr(13) + Chr(10)
//	ElseIf SX1->( MsSeek( xFilial("SX1")+"PLSR15    " + "06"))
aAdd(aSX1,{"PLSR15"					, ; //X1_GRUPO
"06"								, ; //X1_ORDEM
"Prestador ate"						, ; //X1_PERGUNT
"Prestador ate"						, ; //X1_PERSPA
"Prestador ate"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL

cTexto  += ("Alterada a pergunta 06 do grupo PLSR15") + Chr(13) + Chr(10)
//	ElseIf SX1->( MsSeek( xFilial("SX1")+"PLSR25" + "05"))
aAdd(aSX1,{"PLSR25"					, ; //X1_GRUPO
"05"								, ; //X1_ORDEM
"Prestador de"						, ; //X1_PERGUNT
"Prestador de"						, ; //X1_PERSPA
"Prestador de"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL

cTexto  += ("Alterada a pergunta 05 do grupo PLSR25") + Chr(13) + Chr(10)
//	ElseIf SX1->( MsSeek( xFilial("SX1")+"PLSR25" + "06"))
aAdd(aSX1,{"PLSR25"					, ; //X1_GRUPO
"06"								, ; //X1_ORDEM
"Prestador ate"						, ; //X1_PERGUNT
"Prestador ate"						, ; //X1_PERSPA
"Prestador ate"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL

cTexto  += ("Alterada a pergunta 06 do grupo PLSR25") + Chr(13) + Chr(10)
//	ElseIf SX1->( MsSeek( xFilial("SX1")+"PLSR30" + "05"))
aAdd(aSX1,{"PLSR30"					, ; //X1_GRUPO
"05"								, ; //X1_ORDEM
"Prestador de"						, ; //X1_PERGUNT
"Prestador de"						, ; //X1_PERSPA
"Prestador de"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL

cTexto  += ("Alterada a pergunta 05 do grupo PLSR30") + Chr(13) + Chr(10)
//	ElseIf SX1->( MsSeek( xFilial("SX1")+"PLSR30" + "06"))
aAdd(aSX1,{"PLSR30"					, ; //X1_GRUPO
"06"								, ; //X1_ORDEM
"Prestador ate"						, ; //X1_PERGUNT
"Prestador ate"						, ; //X1_PERSPA
"Prestador ate"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += ("Alterada a pergunta 06 do grupo PLSR30") + Chr(13) + Chr(10)

aAdd(aSX1,{"PLSR35"					, ; //X1_GRUPO
"05"								, ; //X1_ORDEM
"Prestador de"						, ; //X1_PERGUNT
"Prestador de"						, ; //X1_PERSPA
"Prestador de"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += ("Alterada a pergunta 05 do grupo PLSR35") + Chr(13) + Chr(10)

aAdd(aSX1,{"PLSR35"					, ; //X1_GRUPO
"06"								, ; //X1_ORDEM
"Prestador ate"						, ; //X1_PERGUNT
"Prestador ate"						, ; //X1_PERSPA
"Prestador ate"						, ; //X1_PERENG
NIL									, ; //X1_VARIAVL
NIL									, ; //X1_TIPO
NIL									, ; //X1_TAMANHO
NIL									, ; //X1_DECIMAL
NIL									, ; //X1_PRESEL
NIL									, ; //X1_GSC
NIL									, ; //X1_VALID
NIL									, ; //X1_VAR01
NIL									, ; //X1_DEF01
NIL									, ; //X1_DEFSPA1
NIL									, ; //X1_DEFENG1
NIL									, ; //X1_CNT01
NIL									, ; //X1_VAR02
NIL									, ; //X1_DEF02
NIL									, ; //X1_DEFSPA2
NIL									, ; //X1_DEFENG2
NIL									, ; //X1_CNT02
NIL									, ; //X1_VAR03
NIL									, ; //X1_DEF03
NIL									, ; //X1_DEFSPA3
NIL									, ; //X1_DEFENG3
NIL									, ; //X1_CNT03
NIL									, ; //X1_VAR04
NIL									, ; //X1_DEF04
NIL									, ; //X1_DEFSPA4
NIL									, ; //X1_DEFENG4
NIL									, ; //X1_CNT04
NIL									, ; //X1_VAR05
NIL									, ; //X1_DEF05
NIL									, ; //X1_DEFSPA5
NIL									, ; //X1_DEFENG5
NIL									, ; //X1_CNT05
NIL									, ; //X1_F3
NIL									, ; //X1_PYME
NIL									, ; //X1_GRPSXG
NIL									, ; //X1_HELP
NIL									, ; //X1_PICTURE
NIL									} ) //X1_IDFIL
cTexto  += ("Alterada a pergunta 06 do grupo PLSR35") + Chr(13) + Chr(10)

dbSelectArea("SX1")
SX1->(DbSetOrder(1))

For i := 1 To Len(aSX1)
	If ! Empty(aSX1[i][1])
		If ! SX1->(dbSeek(Padr(aSX1[i,1],nTamSx1)+aSX1[i,2]))
			SX1->(RecLock("SX1",.T.))
		Else
			SX1->(RecLock("SX1",.F.))
		EndIf
		
		For j:=1 To Len(aSX1[i])
			If FieldPos(aEstrut[j])>0 .And. aSX1[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
			EndIf
		Next j
		SX1->(MsUnLock())
	EndIf
Next i

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSX2 ³ Autor ³ Clayton Santana       ³ Data ³ 21/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Tabelas       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX2()

Local aSX2           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX2	         := .F.
Local cTexto         := '' 
//Local cOrdem         := ""

aEstrut:= {"X2_CHAVE", "X2_PATH", "X2_ARQUIVO", "X2_NOME", "X2_NOMESPA", "X2_NOMEENG", "X2_ROTINA", "X2_MODO",;
		   "X2_DELET", "X2_TTS", "X2_UNICO", "X2_PYME", "X2_MODULO", "X2_DISPLAY"}
       
dbSelectArea("SX2")
SX2->(DbSetOrder(1))

aAdd(aSX2,{"BA4"})
aAdd(aSX2,{"BAC"})
aAdd(aSX2,{"BAQ"})
aAdd(aSX2,{"BBD"})
aAdd(aSX2,{"BD5"})
aAdd(aSX2,{"BD6"})
aAdd(aSX2,{"BD7"})
aAdd(aSX2,{"BDO"})
aAdd(aSX2,{"BIP"})
aAdd(aSX2,{"BKC"})
aAdd(aSX2,{"BVX"})
aAdd(aSX2,{"BW4"})

dbSelectArea("SX2")
SX2->(DbSetOrder(1))
For i := 1 To Len(aSX2)
	If SX2->(dbSeek(aSX2[i,1]))
		SX2->(RecLock("SX2",.F.))
		If aSX2[i,1] $ "BA4" 
			X2_NOME    := "Solicitantes"
			X2_NOMESPA := "Solicitantes"
			X2_NOMEENG := "Solicitantes"
			cTexto  += Chr(13) + Chr(10)+("Alterada a descriçao da tabela BA4") + Chr(13) + Chr(10)
		ElseIf aSX2[i,1] $ "BAC" 
		    X2_NOME    := "Indices de Utilização"
			X2_NOMESPA := "Indices de Utilização"
			X2_NOMEENG := "Indices de Utilização"   
			cTexto  += ("Alterada a descriçao da tabela BAC") + Chr(13) + Chr(10)    
		ElseIf aSX2[i,1] $ "BAQ" 
		    X2_NOME    := "Especialidades"
			X2_NOMESPA := "Especialidades"
			X2_NOMEENG := "Especialidades"
			cTexto  += ("Alterada a descriçao da tabela BAQ") + Chr(13) + Chr(10)   
		ElseIf aSX2[i,1] $ "BBD" 
		    X2_NOME    := "Consultas"
			X2_NOMESPA := "Consultas"
			X2_NOMEENG := "Consultas"
			cTexto  += ("Alterada a descriçao da tabela BBD") + Chr(13) + Chr(10)   
		ElseIf aSX2[i,1] $ "BD5" 
		    X2_NOME    := "Processamento de Contas"
			X2_NOMESPA := "Processamento de Contas"
			X2_NOMEENG := "Processamento de Contas"
			cTexto  += ("Alterada a descriçao da tabela BD5") + Chr(13) + Chr(10)   
		ElseIf aSX2[i,1] $ "BD6" 
		    X2_NOME    := "Eventos de Processamento de Contas"
			X2_NOMESPA := "Eventos de Processamento de Contas"
			X2_NOMEENG := "Eventos de Processamento de Contas"
			cTexto  += ("Alterada a descriçao da tabela BD6") + Chr(13) + Chr(10)   
		ElseIf aSX2[i,1] $ "BD7" 
		    X2_NOME    := "Part Honorßrios Prest. Itens"
			X2_NOMESPA := "Part Honorßrios Prest. Itens"
			X2_NOMEENG := "Part Honorßrios Prest. Itens"
			cTexto  += ("Alterada a descriçao da tabela BD7") + Chr(13) + Chr(10) 
		ElseIf aSX2[i,1] $ "BDO" 
		    X2_NOME    := "Faixas Etßrias Classes Prestadores"
			X2_NOMESPA := "Faixas Etßrias Classes Prestadores"
			X2_NOMEENG := "Faixas Etßrias Classes Prestadores" 
			cTexto  += ("Alterada a descriçao da tabela BDO") + Chr(13) + Chr(10)   
		ElseIf aSX2[i,1] $ "BIP" 
		    X2_NOME    := "CompetÛncias Pagamento"
			X2_NOMESPA := "CompetÛncias Pagamento"
			X2_NOMEENG := "CompetÛncias Pagamento"   
			cTexto  += ("Alterada a descriçao da tabela BIP") + Chr(13) + Chr(10)   		  					
		ElseIf aSX2[i,1] $ "BKC" 
		    X2_NOME    := "Unidade Participação"
			X2_NOMESPA := "Unidade Participação"
			X2_NOMEENG := "Unidade Participação"
			cTexto  += ("Alterada a descriçao da tabela BKC") + Chr(13) + Chr(10)   	
		ElseIf aSX2[i,1] $ "BVX" 
		    X2_NOME    := "Auditoria"
			X2_NOMESPA := "Auditoria"
			X2_NOMEENG := "Auditoria"   
			cTexto  += ("Alterada a descriçao da tabela BVX") + Chr(13) + Chr(10) 
		ElseIf aSX2[i,1] $ "BW4" 
		    X2_NOME    := "Porte Procedimentos"
			X2_NOMESPA := "Porte Procedimentos"
			X2_NOMEENG := "Porte Procedimentos"   
			cTexto  += ("Alterada a descriçao da tabela BW4") + Chr(13) + Chr(10) 
		EndIf
		SX2->(MsUnLock())
	EndIf		
Next i			

dbSelectArea("SX2")
SX2->(DbSetOrder(1))
For i := 1 To Len(aSX2)
	If  ! Empty(aSX2[i][1])
		If  ! SX2->(dbSeek(aSX2[i,1]))
			SX2->(RecLock("SX2",.T.))
		Else
			SX2->(RecLock("SX2",.F.))
		EndIf
		lSX2	:= .T.
		If  ! aSX2[i,1] $ cAliasAlt
			cAliasAlt += aSX2[i,1] + "/"
			aAdd(aArqUpd,aSX2[i,1])
		EndIf
		For j:=1 To Len(aSX2[i])
			If FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
			EndIf
		Next j
		SX2->(MsUnLock())
	EndIf
Next i

Return(cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSX3 ³ Autor ³ Geraldo Felix Junior  ³ Data ³ 12/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX3()

Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0                                          
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := '' 
Local cAlias         := ""

aEstrut:= {    "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"    ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ;
,"X3_TITENG"  ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ;
,"X3_NIVEL"   ,"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI"  ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT";
,"X3_VLDUSER" ,"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR" ,"X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ;
,"X3_PYME"    ,"X3_CONDSQL","X3_CHKSQL" ,"X3_IDXSRV" , "X3_ORTOGRA","X3_IDXFLD" }

SX3->(dbSetOrder(1))
SX3->(MsSeek("B02"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "B02",; //X3_ARQUIVO
"73",; //X3_ORDEM
"B02_CODAUD",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
"Codigo do Auditor",; //X3_DESCRIC
"Codigo do Auditor",; //X3_DESCSPA
"Codigo do Auditor",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA
cTexto  += Chr(13) + Chr(10)+("Alterado o campo B02_CODAUD") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("B5A"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "B5A",; //X3_ARQUIVO
"16",; //X3_ORDEM
"B5A_VLRCUS",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
"Vlr.Cus.Pres",; //X3_TITULO
"Vlr.Cus.Pres",; //X3_TITSPA
"Vlr.Cus.Pres",; //X3_TITENG
"Vlr.Custo Prestador",; //X3_DESCRIC
"Vlr.Custo Prestador",; //X3_DESCSPA
"Vlr.Custo Prestador",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA
cTexto  += ("Alterado o campo B5A_VLRCUS") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BAU"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BAU",; //X3_ARQUIVO
"F2",; //X3_ORDEM
"BAU_GUIMED",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
"Guia Prest.",; //X3_TITULO
"Guia Prest.",; //X3_TITSPA
"Guia Prest.",; //X3_TITENG
"Guia Prestador",; //X3_DESCRIC
"Guia Prestador",; //X3_DESCSPA
"Guia Prestador",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA
cTexto  += ("Alterado o campo BAU_GUIMED") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BAX"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BAX",; //X3_ARQUIVO
"03",; //X3_ORDEM
"BAX_CODESP",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
"Especialidade",; //X3_DESCRIC
"Especialidade",; //X3_DESCSPA
"Especialidade",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA
cTexto  += ("Alterado o campo BAX_CODESP")+ Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BBC"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BBC",; //X3_ARQUIVO
"14",; //X3_ORDEM
"BBC_PROMED",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
"Entrar na Produçao?",; //X3_DESCRIC
"Entrar na Produçao?",; //X3_DESCSPA
"Entrar na Produçao?",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA
cTexto  += ("Alterado o campo BBC_PROMED") + Chr(13) + Chr(10)					

SX3->(dbSetOrder(1))
SX3->(MsSeek("BBD"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BBD",; //X3_ARQUIVO
"17",; //X3_ORDEM
"BBD_CODESP",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
"Especialidade",; //X3_DESCRIC
"Especialidade",; //X3_DESCSPA
"Especialidade",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA
cTexto  += ("Alterado o campo BBD_CODESP") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BBF"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BBF",; //X3_ARQUIVO
"03",; //X3_ORDEM
"BBF_CODESP",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
"Especialidade",; //X3_DESCRIC
"Especialidade",; //X3_DESCSPA
"Especialidade",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA
cTexto  += ("Alterado o campo BBF_CODESP") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BBO"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BBO",; //X3_ARQUIVO
"04",; //X3_ORDEM
"BBO_CODESP",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
"Especialidade",; //X3_DESCRIC
"Especialidade",; //X3_DESCSPA
"Especialidade",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA
cTexto  += ("Alterado o campo BBO_CODESP")+ Chr(13) + Chr(10)						

aAdd(aSX3,{	  "BBO",; //X3_ARQUIVO
"26",; //X3_ORDEM
"BBO_SUBESP",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
"Sub Especialidade",; //X3_DESCRIC
"Sub Especialidade",; //X3_DESCSPA
"Sub Especialidade",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA
cTexto  += ("Alterado o campo BBO_SUBESP") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BCD"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BCD",; //X3_ARQUIVO
"12",; //X3_ORDEM
"BCD_CODESP",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
"Especialidade",; //X3_DESCRIC
"Especialidade",; //X3_DESCSPA
"Especialidade",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA
cTexto  += ("Alterado o campo BCD_CODESP") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BCE"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BCE",; //X3_ARQUIVO
"19",; //X3_ORDEM
"BCE_CODESP",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
"Especialidade",; //X3_DESCRIC
"Especialidade",; //X3_DESCSPA
"Especialidade",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA
cTexto  += ("Alterado o campo BCE_CODESP") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BD4"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BD4",; //X3_ARQUIVO
"08",; //X3_ORDEM
"BD4_PORMED",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
"Porte Procedimento",; //X3_TITULO
"Porte Procedimento",; //X3_TITSPA
"Porte Procedimento",; //X3_TITENG
"Porte Procedimento",; //X3_DESCRIC
"Porte Procedimento",; //X3_DESCSPA
"Porte Procedimento",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA
cTexto  += ("Alterado o campo BD4_PORMED") + Chr(13) + Chr(10)
			
SX3->(dbSetOrder(1))
SX3->(MsSeek("BDH"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BDH",; //X3_ARQUIVO
"17",; //X3_ORDEM
"BDH_VLRCOP",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
"Cust OP Serv",; //X3_TITULO
"Cust OP Serv",; //X3_TITSPA
"Cust OP Serv",; //X3_TITENG
"Custo Operac. Serviço",; //X3_DESCRIC
"Custo Operac. Serviço",; //X3_DESCSPA
"Custo Operac. Serviço",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA			
cTexto  += ("Alterado o campo BDH_VLRCOP") + Chr(13) + Chr(10)    
			
SX3->(dbSetOrder(1))
SX3->(MsSeek("BHY"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BHY",; //X3_ARQUIVO
"12",; //X3_ORDEM
"BHY_CODESP",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
"Especialidade",; //X3_DESCRIC
"Especialidade",; //X3_DESCSPA
"Especialidade",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA			
cTexto  += ("Alterado o campo BHY_CODESP") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BR9"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BR9",; //X3_ARQUIVO
"07",; //X3_ORDEM
"BR9_PARMED",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
"Parecer",; //X3_TITULO
"Parecer",; //X3_TITSPA
"Parecer",; //X3_TITENG
"Parecer",; //X3_DESCRIC
"Parecer",; //X3_DESCSPA
"Parecer",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA			
cTexto  += ("Alterado o campo BR9_PARMED") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BSR"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BSR",; //X3_ARQUIVO
"07",; //X3_ORDEM
"BSR_CODESP",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
"Especialidade",; //X3_DESCRIC
"Especialidade",; //X3_DESCSPA
"Especialidade",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA
cTexto  += ("Alterado o campo BSR_CODESP") + Chr(13) + Chr(10)
	  
SX3->(dbSetOrder(1))
SX3->(MsSeek("BSS"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BSS",; //X3_ARQUIVO
"08",; //X3_ORDEM
"BSS_CODESP",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
"Especialidade",; //X3_DESCRIC
"Especialidade",; //X3_DESCSPA
"Especialidade",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA		
cTexto  += ("Alterado o campo BSS_CODESP") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BSU"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BSU",; //X3_ARQUIVO
"05",; //X3_ORDEM
"BSU_CODESP",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
"Especialidade",; //X3_DESCRIC
"Especialidade",; //X3_DESCSPA
"Especialidade",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA
cTexto  += ("Alterado o campo BSU_CODESP") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BTH"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BTH",; //X3_ARQUIVO
"32",; //X3_ORDEM
"BTH_QUECON",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
"Conduta",; //X3_TITULO
"Conduta",; //X3_TITSPA
"Conduta",; //X3_TITENG
"Conduta",; //X3_DESCRIC
"Conduta",; //X3_DESCSPA
"Conduta",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA	
cTexto  += ("Alterado o campo BTH_QUECON") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BTR"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BTR",; //X3_ARQUIVO
"17",; //X3_ORDEM
"BTR_CODESP",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
"Especialidade",; //X3_DESCRIC
"Especialidade",; //X3_DESCSPA
"Especialidade",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA
cTexto  += ("Alterado o campo BTR_CODESP") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BXB"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BXB",; //X3_ARQUIVO
"11",; //X3_ORDEM
"BXB_COMMED",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
"Comentario",; //X3_TITULO
"Comentario",; //X3_TITSPA
"Comentario",; //X3_TITENG
"Comentario Prestador",; //X3_DESCRIC
"Comentario Prestador",; //X3_DESCSPA
"Comentario Prestador",; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA	
cTexto  += ("Alterado o campo BXB_COMMED") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BD6"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BD6",; //X3_ARQUIVO
"G9",; //X3_ORDEM
"BD6_LOCREQ",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
NIL,; //X3_DESCRIC
NIL,; //X3_DESCSPA
NIL,; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
"1=Consultorio;2=Pronto Atendimento;3=Hospital;4=Medicina do Trabalho;5=Medico/Dentista na Empresa;6=Transcricao",; //X3_CBOX
"1=Consultorio;2=Pronto Atendimento;3=Hospital;4=Medicina do Trabalho;5=Medico/Dentista na Empresa;6=Transcricao",; //X3_CBOXSPA
"1=Consultorio;2=Pronto Atendimento;3=Hospital;4=Medicina do Trabalho;5=Medico/Dentista na Empresa;6=Transcricao",; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA	
cTexto  += ("Alterado o campo BD6_LOCREQ") + Chr(13) + Chr(10)

SX3->(dbSetOrder(1))
SX3->(MsSeek("BD7"+"ZZ",.T.))
SX3->(DbSkip(-1))

aAdd(aSX3,{	  "BD7",; //X3_ARQUIVO
"82",; //X3_ORDEM
"BD7_TIPEVE",; //X3_CAMPO
NIL,; //X3_TIPO
NIL,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
NIL,; //X3_DESCRIC
NIL,; //X3_DESCSPA
NIL,; //X3_DESCENG
NIL,; //X3_PICTURE
NIL,; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
"1=Custo Operacional Servico Prestador;2=Custo Operacional Servico Acessorio",; //X3_CBOX
"1=Custo Operacional Servico Prestador;2=Custo Operacional Servico Acessorio",; //X3_CBOXSPA
"1=Custo Operacional Servico Prestador;2=Custo Operacional Servico Acessorio",; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
NIL,;// X3_PYME
NIL,;// X3_CONDSQL
NIL,;// X3_CHKSQL
NIL,;// X3_IDXSRV
NIL,;// X3_ORTOGRA
NIL,;// X3_IDXFLD
NIL})//X3_TELA	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX3                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua( Len(aSX3) )
SX3->( DbSetOrder(2) )
dBSelectArea("SX3")
cCampos := ""
For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		
		lFound := SX3->( dbSeek(aSX3[i,3]) )
		
		If !lFound
			SX3->( RecLock("SX3",.T.) )
			
		Else
			SX3->( RecLock("SX3",.F.) )
		EndIf
		
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+' '
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
		
		For j:=1 To Len(aSX3[i])
		
			// Nao troca a ordem do campo caso o campo ja exista. Para evitar de refazer a ordem se rodar o comp. mais de uma vez.
/*			If j == 2 .and. lFound
				loop
			Endif */
			
			If j <= 42
				If aSX3[i,j] != NIL
					FieldPut(j ,aSX3[i,j])
				EndIf
			Else
				// Grava Help
				cHelp1 := Iif(Len(aSX3[i])>42,aSX3[i,43],"")
				cHelp2 := Iif(Len(aSX3[i])>43,aSX3[i,44],"")
				cHelp3 := Iif(Len(aSX3[i])>44,aSX3[i,45],"")
				cHelp4 := Iif(Len(aSX3[i])>45,aSX3[i,46],"")
				cHelp5 := Iif(Len(aSX3[i])>46,aSX3[i,47],"")
				cHelp6 := Iif(Len(aSX3[i])>47,aSX3[i,48],"")
				cCampo := aSX3[i,3]
				
				PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
				{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
				{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)
			Endif
		Next j
		
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
next i

If lSX3
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
	cTexto += "Sendo criados/alterados os seguintes campos: "+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10)
EndIf

Return(cTexto)      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSIX ³ Autor ³ Clayton Santana       ³ Data ³ 21/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PLSAtuSX6()

Local aSX6           := {}
Local aEstrut        := {}
Local i              := 0                                          
Local j              := 0
Local cTexto         := '' 
//Local cChavSX6	:= ''

aEstrut:= {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2",;
		   "X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME","X6_VALID","X6_INIT1","X6_DEFPOR","X6_DEFSPA","X6_DEFENG1"}

aAdd(aSX6,{	SX6->X6_FIL,"MV_PLSCDCO"})
aAdd(aSX6,{	SX6->X6_FIL,"MV_PLSINTC"})
                               
dbSelectArea("SX6")
SX6->(DbSetOrder(1))
For i := 1 To Len(aSX6)
	If MsSeek(aSX6[i,1]+aSX6[i,2])
		SX6->(RecLock("SX6",.F.))   
		If aSX6[i,2] == "MV_PLSCDCO" 
			X6_DESCRIC := "Codigo padrao da consulta da Agenda"
			X6_DSCSPA  := "Codigo padrao da consulta da Agenda"
			X6_DSCENG  := "Codigo padrao da consulta da Agenda"
			cTexto  += ("Alterado o parâmetro MV_PLSCDCO") + Chr(13) + Chr(10)
			
		ElseIf aSX6[i,2] == "MV_PLSINTC" 
			X6_DESCRIC := "Tempo de intervalo entre cada consulta"		
			X6_DSCSPA  := "Tempo de intervalo entre cada consulta"		
			X6_DSCENG  := "Tempo de intervalo entre cada consulta"		
			cTexto  += ("Alterado o parâmetro MV_PLSINTC") + Chr(13) + Chr(10)
			
		EndIf
		SX6->(MsUnLock())
	EndIf		
Next i

dbSelectArea("SX6")
SX6->(DbSetOrder(1))
For i:= 1 To Len(aSX6)
	If Msseek(aSX6[i,1]+aSX6[i,2])
		RecLock("SX6",.F.)
		For j:=1 To Len(aSX6[i])
			If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSX6[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
	EndIf
	IncProc("Atualizando Parâmetros...")
Next i

Return(cTexto)    

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDPLSUNI ºAutor  ³Microsiga           º Data ³  04/30/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PlsAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
LOCAL cTexto	:= ''
LOCAL cChavSXB	:= ''
LOCAL j
LOCAL i

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

aAdd(aSXB,{"BKLPLS","1","01","DB"})
aAdd(aSXB,{"BPQPLS","2","01","01"})
aAdd(aSXB,{"BPQPLS","4","01","01"})
aAdd(aSXB,{"BPQPLS","4","01","02"})

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i := 1 To Len(aSXB)
	If MsSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		SXB->(RecLock("SXB",.F.))   
		If aSXB[i,1] == "BKLPLS" .And. aSXB[i,2] == "1" .And. aSXB[i,3] == "01" .And. aSXB[i,4] == "DB"
			XB_DESCRI  := "Porte Procedimento"
			XB_DESCSPA := "Porte Procedimento"
			XB_DESCENG := "Porte Procedimento"
			cTexto  += ("Alterada a Consulta Padrão BKLPLS, Tipo 1, Sequencia 01, Coluna DB") + Chr(13) + Chr(10)
			
		ElseIf aSXB[i,1] == "BPQPLS" .And. aSXB[i,2] == "2" .And. aSXB[i,3] == "01" .And. aSXB[i,4] == "01"
			XB_DESCRI  := "Codigo do Prestador"
			XB_DESCSPA := "Codigo do Prestador"
			XB_DESCENG := "Codigo do Prestador"
			cTexto  += ("Alterada a Consulta Padrão BPQPLS, Tipo 2, Sequencia 01, Coluna 01") + Chr(13) + Chr(10) 
			                                                                 
		ElseIf aSXB[i,1] == "BPQPLS" .And. aSXB[i,2] == "4" .And. aSXB[i,3] == "01" .And. aSXB[i,4] == "01"
			XB_DESCRI  := "Codigo do Prestador"
			XB_DESCSPA := "Codigo do Prestador"
			XB_DESCENG := "Codigo do Prestador"
			cTexto  += ("Alterada a Consulta Padrão BPQPLS, Tipo 4, Sequencia 01, Coluna 01") + Chr(13) + Chr(10) 
			
		ElseIf aSXB[i,1] == "BPQPLS" .And. aSXB[i,2] == "4" .And. aSXB[i,3] == "01" .And. aSXB[i,4] == "02"
			XB_DESCRI  := "Nome do Prestador"
			XB_DESCSPA := "Nome do Prestador"
			XB_DESCENG := "Nome do Prestador"
			cTexto  += ("Alterada a Consulta Padrão BPQPLS, Tipo 4, Sequencia 01, Coluna 02") + Chr(13) + Chr(10) 
					
		EndIf
		SXB->(MsUnLock())
	EndIf		
Next i

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	cChavSXB := PADR(aSXB[i,1],len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]
	
	If !dbSeek(cChavSxb)
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	EndIf
	
	For j:=1 To Len(aSXB[i])
		If j == 10 // Ignora a ultima posicao...
			Exit
		Endif
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	IncProc("Atualizando Consultas Padrão...")
Next i

Return(cTexto)    

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun??o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function  UpdEmp(aRecnoSM0,lOpen)

	Local cVar     := Nil
	Local oDlg     := Nil
	Local cTitulo  := "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
	Local lMark    := .F.
	Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
	Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
	Local oChk     := Nil
	Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},"Processando","Aguarde, processando preparação dos arquivos",.F.)}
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
			Aviso( cTitulo, "Nao existe bancos a consultar", {"Ok"} )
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
//| Para marcar e desmarcar todos existem duas opçoes, acompanhe...
////////////////////////////////////////////////////////////////////


		@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ;
		ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())

		DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg CENTER
	Endif

Return