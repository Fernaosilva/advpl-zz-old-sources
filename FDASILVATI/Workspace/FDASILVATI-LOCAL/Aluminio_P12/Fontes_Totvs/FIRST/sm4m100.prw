#INCLUDE "PROTHEUS.CH"
#INCLUDE "SM4M100.CH"
#INCLUDE "SHELL.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³SM4M100   ³ Autor ³Daniel A.M.Moreira     ³ Data ³20.08.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Instrucao Normativa 59                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function SM4M100()

Local aArea:=GetArea()
Local cTitulo:=	STR0001 //"Instrucoes Normativas"
Local cMsg1:=STR0002 //"Este programa gera arquivo pr‚-formatado dos lan‡amentos fiscais"
Local cMsg2:=STR0003 //"para entrega as Secretarias da Receita Federal, atendendo ao lay-out"
Local cMsg3:=STR0004 //"das Instrucoes Normativas. Dever  ser executado em modo mono-usu rio."
Local nOpcA:= 0
Local nTotReg:= 0
Local cNorma:= ""
Local cDest:= ""
Local cDir:= ""
Local cVar:= ""
Local aFilsCalc:={}
Local cFilBack:=cFilAnt
Local nForFilial:= 0
Local cMsg:=""
Local cNewFile:=""
Local cDrive:= ""
Local cExt:=""
Local cDirRec:=""
Local nProcFil:=0         
Local aProcFil:={.F.,cFilAnt}
Local aPerg:={}     
Local cPerg:="M4M100"

Private dDmainc
Private dDmaFin
Private nMoedTit := 1
Private cNrLivro
Private nMes
Private nAno
Private aReturn := {}

AAdd(aPerg,{cPerg,"01","Data Inicial       ?","¨Fecha Inicial     		?","Initial Date       ?","mv_ch1","D",8,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{cPerg,"02","Data Final         ?","¨Fecha Final       		?","Final Date         ?","mv_ch2","D",8,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{cPerg,"03","Instr.Normativa    ?","¨Instruc.Normativa 		?","Normat.Instruction ?","mv_ch3","C",8,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{cPerg,"04","Arq.Destino        ?","¨Archivo Destino   		?","Target File        ?","mv_ch4","C",40,0,0,"G","","","","","","01/01/02","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{cPerg,"05","Diretório          ?","¨Directorio        		?","Directory          ?","mv_ch5","C",30,0,0,"G","","","","","","31/12/05","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{cPerg,"06","Seleciona Filiais  ?","¨Selecciona Sucursales	?","Select Branches    ?","mv_ch6","C",1,0,2,"C","","","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""})

//Cria o grupo de perguntas no SX1
CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da Interface com o usuario                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

FormBatch(cTitulo,{OemToAnsi(cMsg1),OemToAnsi(cMsg2),OemToAnsi(cMsg3)},;
	{ { 5,.T.,{|o| Pergunte(cPerg,.T.) }},;
	{ 1,.T.,{|o| nOpcA := 1,o:oWnd:End()}},;
	{ 2,.T.,{|o| nOpca := 2,o:oWnd:End()}}})

If ( nOpcA==1 )
	cNorma   := AllTrim(MV_PAR03)+ ".INI"
	cDest    := AllTrim(MV_PAR04)
	cDir     := AllTrim(MV_PAR05)
	dDmainc  := MV_PAR01
	dDmaFin  := MV_PAR02
	dDataIni := MV_PAR01
	dDataFim := MV_PAR02
	nProcFil := MV_PAR06
	
	aFilsCalc := MatFilCalc( mv_par06 == 1 )

	If Empty( aFilsCalc )
		Return
	EndIf

	For nForFilial := 1 To Len( aFilsCalc )

		If aFilsCalc[ nForFilial, 1 ]

			cFilAnt := aFilsCalc[ nForFilial, 2 ]
			MV_PAR01 := dDataIni
			MV_PAR02 := dDataFim
			
			cNewFile := cDir + cDest
			
			SplitPath(cNewFile,@cDrive,@cDir,@cDest,@cExt)

			cDir := cDrive + cDir
			cDest+= cExt
			
			If nProcFil == 1
				cDirRec := cDir + cFilAnt + "\"  
				aProcFil := {.T.,cFilAnt}
			Else
				cDirRec := cDir          
				aProcFil := {.F.,cFilAnt}
			EndIf
			
			Makedir(cDirRec)
			
			//dbSelectArea("SX3") daniel 
			//dbSetOrder(1)
			Processa({||ProcNorma(cNorma,cDest,cDirRec,aProcFil)})
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Reabre os Arquivos do Modulo desprezando os abertos pela Normativa      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbCloseAll()
			//OpenFile(SubStr(cNumEmp,1,2))
			FOpen(SubStr("01",1,2))

		EndIf

	Next nForFilial

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura area                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilAnt := cFilBack
RestArea(aArea)
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ReadNorma ³ Autor ³Daniel A.M.Moreira     ³ Data ³20.08.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de Leitura dos arquivos de Instrucao Normativa       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com o Lay-Out da Instr.Normativa                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Arquivo                                              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ReadNorma(cNorma, lImprime, cMdb, cMaskVlr, lXml)

Local aNorma 	:= {}
Local cLinha 	:= ""
Local aArq      := {{}}
Local aAlias 	:= {{}}//{NIL,NIL,NIL}
Local aPre	 	:= {{}}
Local aPos	 	:= {{}}
Local aPreReg	:= {{}}
Local aPosReg	:= {{}}
Local aStru  	:= {{}}
Local aConteudo	:= {{}}
Local aContReg	:= {{}}
Local aIni      := {{}}
Local cAux		:= ""
Local aArea		:= GetArea()
Local nNivel   	:= 1
Local aImprime 	:= {.F.,,,,.F.}
Local aDelimit  := {{}}
Local aConsolidado	:=	{{"cFilAnt", "cFilAnt", "", ""}}
Local aChv		:=	{}
Local aOrd		:=	{""}
Local cLay      := ""

Default cMaskVlr	:=	""
Default cMdb 		:= 	{}
Default lImprime	:=	.F.
Default lXml		:=	.F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do Arquivo a Ser Lido                                         ³
//³                                                                        ³
//³[XXX] Onde XXX eh o Alias Principal - Identifica um Registro de Arquivo³
//³(ARQ) Definicao do Nome do Arquivo TXT referente ao Bloco []            ³
//³(PRE) Pre-Processamento do Registro de Arquivo                          ³
//³(PREREG) Pre-Processamento para cada registro do Alias Principal        ³
//³WWWWWWWWWW X YYY Z CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC ³
//³|          | |   | |                                                    ³
//³|          | |   | -> Conteudo                                          ³
//³|          | |   | -> Numero de Decimais                                ³
//³|          | | -----> Tamanho da Coluna                                 ³
//³|          | -------> Formato de Gravacao ( Numerico Caracter Data      ³
//³| ------------------> Nome da Coluna                                    ³
//³(POSREG) Pos-Processamento para cada registro do Alias Principal        ³
//³(POS) Pos-Processamento do Registro de Arquivo                          ³
//³(INI:<Nome>) Normativa a ser processada apos este registro.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a Abertura do Arquivo NormaXXX.Ini                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (File(cNorma))
	FT_FUse(cNorma)
	FT_FGotop()

	While ( !FT_FEof() )
		cLinha := FT_FREADLN()

		Do Case
		Case "["==SubStr(cLinha,1,1)
			If ( !Empty(aAlias[nNivel]) )
				aadd(aNorma,{ aAlias,aPre,aPreReg,aPos,aPosReg,aStru,aConteudo,aArq,aContReg,aINI, aImprime, aDelimit, aConsolidado, aChv, aOrd,cLay})
				aPre 		:= {{}}
				aPreReg 	:= {{}}
				aPos		:= {{}}
				aPosReg		:= {{}}
				aStru		:= {{}}
				aConteudo	:= {{}}
				aContReg	:= {{}}
				aINI    	:= {{}}					
				aAlias		:= {{}} //{NIL,NIL,NIL}
				nNivel   	:= 1
				aArq        := {{}}
				aDelimit 	:= {{}}
				aConsolidado:=	{{"cFilAnt", "cFilAnt", "", ""}}
				aChv		:=	{{}}
			EndIf
			aAlias[nNivel] := SubStr(cLinha,2,3)
			If nNivel <= 1
				cLay       := AllTrim(SubStr(cLinha,6,Len(cLinha)-6))
				If Len(cLay)>47
					cLay   := SubStr(cLay,1,47)+"..."
				EndIf
			EndIf
			aImprime 	:= {.F.,,,,.F.}
			aOrd		:=	{""}
		Case "{"==SubStr(cLinha,1,1)
			nNivel++
			aadd(aAlias,SubStr(cLinha,2,3))
			aadd(aPre,{})
			aadd(aPreReg,{})
			aadd(aPos,{})
			aadd(aPosReg,{})
			aadd(aStru,{})
			aadd(aConteudo,{})
			aadd(aContReg,{})
			aadd(aINI,{})
			aadd(aArq,{})
			aadd(aDelimit,{})
			aAdd(aConsolidado, {"cFilAnt", "cFilAnt", "", ""})
			aadd(aChv,{})
			aadd(aOrd,"")

			//Identifica em que ordem deve ser impresso um determinado registro no INI. Esta clausula deve ser utilizada para os blocos
			//	que nao possuem Alias, ou seja, deve ser XXX e que o bloco esteja no INI principal (nao podendo estar dentro de um outro
			//	INI chamado pelo principal. Ex: SISIF). Um exemplo de utilizacao eh para totalizador, onde os valores calculados durante o
			//	o processamento do INI deverao compor o registro HEADER, na primeira linha do meio-magnetico.
			//	- Sua clausula pode indicar TOP para o primeiro registro do meio-magnetico ou BOT (Bottom) para o ultimo registro do meio-magnetico.
			//	- Se nao for informado, sera considerado na posicao em que aparecer no INI.
			//
			//INI Utilizado: GIARS.INI
		Case "(ORD"==SubStr (cLinha,1,4)
			aOrd[nNivel]	:=	AllTrim (SubStr (cLinha, 6))

			//Esta chave eh utilizada para otimizar o while quando nao for possivel implementar um FSQUERY por exemplo, esta chave faz
			//	parte do while para a tabela passada como Alias no bloco do registro.
		Case "(CHV"==SubStr (cLinha,1,4)
			aChv[nNivel]	:=	AllTrim (SubStr (cLinha, 6))

		Case "//"==SubStr (cLinha,1,2)
			//Nao faz nada, pois eh comentario.                                        	

			//Esta clausula define uma mascara padrao para todos os campos valores gerados pela IN no meio-magnetico.
			//	Ex. MANAD.INI: @MASKVLR="@E 9999999.99"
		Case "@MASKVLR="==SubStr (cLinha,1,9)
			cMaskVlr	:=	&(AllTrim (SubStr (cLinha, 10)))

		Case "(CONSOLIDADO)"==SubStr (cLinha,1,13)
			aConsolidado[nNivel]	:=	&(AllTrim (SubStr (cLinha, 14)))

		Case "(ARQ"==SubStr(cLinha,1,4) .And.(")"==SubStr(cLinha,5,1).or.")"==SubStr(cLinha,6,1)).And. !Empty(aAlias[nNivel])
			cAux := AllTrim(SubStr(cLinha,7))
			If ("&"$cAux)
				cAux	:=	&(AllTrim(SubStr (cAux, At ("&", cAux)+1)))
			EndIf
			//
			If ( !Empty(cAux) )
				aadd(aArq[nNivel],cAux)
			EndIf
		Case "(PRE"==SubStr(cLinha,1,4) .And.(")"==SubStr(cLinha,5,1).or.")"==SubStr(cLinha,6,1)).And. !Empty(aAlias[nNivel])
			cAux := AllTrim(SubStr(cLinha,7))
			If ( !Empty(cAux) )
				aadd(aPre[nNivel],cAux)
			EndIf
		Case "(IMP"==SubStr(cLinha,1,4)
			aImprime	:=	&(AllTrim (AllTrim (SubStr (cLinha, 6))))

		Case "(LEG"==SubStr(cLinha,1,4)

		Case "(CMP"==SubStr(cLinha,1,4)

		Case "(DEL"==SubStr(cLinha,1,4)
			If ("&"$AllTrim (AllTrim (SubStr (cLinha, 6))))
				aDelimit[nNivel]	:=	&(SubStr (AllTrim (SubStr (cLinha, 6)),2))
			Else
				aDelimit[nNivel]	:=	AllTrim (AllTrim (SubStr (cLinha, 6)))
			EndIf

		Case "(PREREG"==SubStr(cLinha,1,7) .And. !Empty(aAlias[nNivel])
			cAux := AllTrim(SubStr(cLinha,10))
			If ( !Empty(cAux) )
				aadd(aPreReg[nNivel],cAux)
			EndIf

		Case "(POS"==SubStr(cLinha,1,4) .And.(")"==SubStr(cLinha,5,1).or.")"==SubStr(cLinha,6,1)) .And. !Empty(aAlias[nNivel])
			cAux := AllTrim(SubStr(cLinha,7))
			If ( !Empty(cAux) )
				aadd(aPos[nNivel],cAux)
			EndIf

		Case "(POSREG"==SubStr(cLinha,1,7) .And. !Empty(aAlias[nNivel])
			cAux := AllTrim(SubStr(cLinha,10))
			If ( !Empty(cAux) )
				aadd(aPosReg[nNivel],cAux)
			EndIf

		Case "(CONT"==SubStr(cLinha,1,5) .And. !Empty(aAlias[nNivel])
			cAux := AllTrim(SubStr(cLinha,7))
			If ( !Empty(cAux) )
				aadd(aContReg[nNivel],cAux)
			EndIf	

		Case "(INI:"==SubStr(cLinha,1,5)
			cAux := AllTrim(SubStr(cLinha,6))
			If ( !Empty(cAux) )
				aadd(aIni[nNivel],Left(cAux,Len(cAux)-1))
			EndIf	
		Case "@MDB="==SubStr(cLinha,1,5)
			cMdb	:=	AllTrim (SubStr (cLinha,6))
		Case "@XML"==SubStr(cLinha,1,4)
			lXml	:=	.T.
		OtherWise
			If !lImprime .And. aImprime[1]
				lImprime	:=	.T.
			EndIf
			If ( !Empty(aAlias[nNivel]) ) .And. !Empty(SubStr(cLinha,01,10))
				aadd(aStru[nNivel], {	SubStr(cLinha,01,10) ,; 		//Campo
					SubStr(cLinha,12,01) ,; 		//Tipo
					Val(SubStr(cLinha,14,03)) ,; 	//Tamanho
					Val(SubStr(cLinha,18,01)) })	//Decimal

				aadd(aConteudo[nNivel], SubStr(cLinha,20) )

			EndIf

		EndCase
		FT_FSkip()
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona o ultimo registro                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( !Empty(aAlias[nNivel]) )
		aadd(aNorma,{ aAlias,aPre,aPreReg,aPos,aPosReg,aStru,aConteudo,aArq,aContReg,aINI, aImprime, aDelimit, aConsolidado, aChv, aOrd , cLay})
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Fecha o Arquivo NormaXXX.INI                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FT_FUse()
Else
	Help(" ",1,"NORMAERRO1")
EndIf

RestArea(aArea)

Return(aNorma)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ProcNorma ³ Autor ³Daniel A.M.Moreira     ³ Data ³20.08.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Processamento de Instr.Normativa                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Arquivo da Normativa                                 ³±±
±±³          ³ExpC2: Arquivo de Destino                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ProcNorma(cNorma,cDest,cDir,aProcFil)

Local aArea 	 := GetArea()
Local lImprime	 :=	.F.
Local cMdb		 :=	""
Local cMaskVlr   :=	""
Local lXml       := .F.
Local aNorma     :=	ReadNorma(cNorma, @lImprime, @cMdb, @cMaskVlr, @lXml)
Local cTrab	     := CriaTrab(,.F.)+".TXT"
Local nHandle    := 0
Local nX     	 := 0
Local lApaga   	 := .T.
Local aArqSpool  := {}
Local cBuffer    := ""
Local aBufferFim := {}
Local nIndBuf    := 0
Local nExcluidos := 0

DEFAULT cDir 		:= ""                           
Default aProcFil	:= {.F.,cFilAnt}

nHandle 	:= FCreate(cTrab,0)

If ( FError() == 0 )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Declara Variaveis que podem ser utilizadas nas Normativas.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private _aTotal[100]
	Private lAbtMT950	:=	.F.
	Private cDirNorma	:= cDir
	Private aFilInfo 	:= FWFilManut(cFilAnt)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o Numero de Registros da Normativa a Processar                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcRegua(Len(aNorma)+1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processa a Normativa                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aEval(aNorma,{|x| IncProc(x[16]),aadd(aBufferFim,RegNorma(x,@nHandle,@cTrab,cDir,cMaskVlr,lXml,aProcFil))})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Encerra o arquivo binario                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FClose(nHandle)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua a gravacao no Cliente                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to len(aNorma)
		If len(aNorma[nX][8][1]) > 0
			If !Empty(aNorma[nX][8][1][1])
				If (aNorma[nX][11][1])	//Se for para gerar registro no spool
					aAdd (aArqSpool, aNorma[nX][8][1][1])
				EndIf
				lApaga := .F.
			EndIf
		EndIf	
	Next nX	

	For nX := 1 To Len(aBufferFim)
		If aBufferFim[nX]<>Nil .And. (Empty(aBufferFim[nX]) .Or. (!"T"$SubStr (aBufferFim[nX], 1, 1) .And. !"B"$SubStr (aBufferFim[nX], 1, 1)))
			aDel(aBufferFim,nX)
			nExcluidos++
			nX := 0
		EndIf
	Next nX
	aSize(aBufferFim,Len(aBufferFim)-nExcluidos)	
	If !Empty (aBufferFim)	
		FErase (cDir+cDest)
		nHdle := FCreate (cDir+cDest, 0)
		
		For nIndBuf := 1 To Len(aBufferFim)
			If ("T"$SubStr (aBufferFim[nIndBuf], 1, 1))
				FWrite(nHdle, SubStr (aBufferFim[nIndBuf], 2)+Chr(13)+Chr(10))
			EndIf
		Next nIndBuf

		FT_FUse (cTrab)
		FT_FGoTop ()

		Do While !FT_FEoF ()
			cBuffer := FT_FReadLn ()
			FWrite(nHdle, cBuffer+Chr(13)+Chr(10))
			//
			FT_FSkip ()
		EndDo

		For nIndBuf := 1 To Len(aBufferFim)
			If ("B"$SubStr (aBufferFim[nIndBuf], 1, 1))
				FWrite(nHdle, SubStr (aBufferFim[nIndBuf], 2)+Chr(13)+Chr(10))
			EndIf
		Next nIndBuf

		FT_FUse ()
		FClose (nHdle)
	Else	
		If lApaga
			Ferase(cDir+cDest)
			__CopyFIle(cTrab,cDir+cDest)
			Ferase(cTrab)
		Else
			If !lAbtMT950
					If cPaisLoc <> "MEX"
						Aviso(STR0005,; //"Instrucoes Normativas"
							STR0006,; //"Esta instrucao normativa possui arquivos de destino especificos e portanto o parametro de destino nao foi respeitado!"
							{"OK"})
					Endif
			Endif
		EndIf	
	EndIf
	Ferase(cTrab)
Else
	Help(" ",1,"NORMAERRO2")
EndIf

If (lImprime) .And. !(lAbtMt950)
	ImpSpool (cNorma, cDest, cDir, aArqSpool)
EndIf
//
If !Empty (cMdb)
	If (File (cDir+cMdb))
		FErase (cDir+cMdb)
	EndIf
	WaitRun ("TxtToMdb "+cDir+cDest+" "+cDir+cMdb+" -ver=4", SW_HIDE)
EndIf
//
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RegNorma  ³ Autor ³Daniel A.M.Moreira     ³ Data ³20.08.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Processa um registro de Instrucao Normativa                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Registro da Norma                                    ³±±
±±³          ³ExpN1: Handle do Arquivo a Ser Gravado                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function RegNorma(aReg,nHandle,cTrab,cDir, cMaskVlr, lXml,aProcFil)

Local aArea		:= GetArea()
Local aArea1	:= {}
Local aArea2	:= {}
Local aArea3	:= {}
Local aAlias	:= aReg[1]
Local aPre	 	:= aReg[2]
Local aPreReg	:= aReg[3]
Local aPos		:= aReg[4]
Local aPosReg   := aReg[5]
Local aStru		:= aReg[6]
Local aConteudo := aReg[7]
Local aArq		:= aReg[8]
Local aContReg	:= aReg[9]
Local aINI      := aReg[10]
Local aDelimit	:= aReg[12]
Local aConsolidado := aReg[13]
Local aChv		:= aReg[14]
Local aOrd		:= aReg[15]
Local cFilDe		:=	""
Local cFilAte		:=	"" 
Local cFilBack  := "" //Filial corrente
Local cChaveCons	:=	""
Local cCmpGrvCon	:=	""
Local aArqNew		:=	{}
Local uConteudo
Local cBuffer		:= ""
Local nCntFor		:= 0
Local bError
Local lContinua 	:= Len(aStru) > 0
Local nNivel    	:= 0
Local cDelimit  	:= ""
//Local aAreaSm0	 	:=	SM0->(GetArea ()) daniel
Local cBufferFim 	:= ""
Local aChvNivel		:= {.F., .F., .F.}
Local aSkipChv		:=	{.F., .F., .F.}

Default lXml 		:= .F.                                               
Default aProcFil	:= {.F.,cFilAnt}

//
//lAbtMt950 - Aborta a rotina
If (lAbtMT950)
	//RestArea(aAreaSm0) daniel
	Return (cBufferFim)
EndIf

If aAlias[1] <> "XXX"
	dbSelectArea(aAlias[1])
EndIf

aArea1 := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona o cFilAnt sempre na filial que esta sendo processada³
//³atraves da selecao do aFisCalc.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aProcFil[1]
	cFilAnt := aProcFil[2]
Endif

cFilBack 	:= cFilAnt
cFilDe		:=	&(aConsolidado[1][1])	//Filial de passado pelo INI
cFilAte		:=	&(aConsolidado[1][2])	//Filial ate passado pelo INI
cChaveCons	:=	aConsolidado[1][3]
cCmpGrvCon	:=	aConsolidado[1][4]
If Empty (cFilDe) .And. Empty (cFilAte)
	cFilDe		:=	cFilAnt
	cFilAte		:=	cFilAnt
EndIf
If (cFilDe#cFilAte)
	TrbConso (1, 1, aStru, cChaveCons, @aArqNew)
EndIf

/*
DbSelectArea("SM0")
SM0->(DbSeek (cEmpAnt+cFilDe, .T.))
*/

dbSelectArea("XX2")
dbSetOrder(1)
dbSeek(cFilDe,.T.)
Do While !XX2->(Eof ()) .And. XX2->(XX2_GRUPO + XX2_CODFIL)<=cFilAte
	cFilAnt	:=	XX2->(XX2_GRUPO + XX2_CODFIL)//SM0->M0_CODFIL

	If aAlias[1] <> "XXX"
		dbSelectArea(aAlias[1])
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua o Pre-Processamento                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aEval(aPre[1],{|x| &(x) })

	If aAlias[1] <> "XXX"

		dbSelectArea(aAlias[1])
		
		aChvNivel[1] := ( Len(aChv)>=1 .And. !Empty(aChv[1]) )
		
		While ( !Eof() ) .And. lContinua .And. Iif (aChvNivel[1], &(aChv[1]), .T.)
		
			cBuffer := ""
			aSkipChv	:=	{.T., .F., .F.}	//Controle para execucao do skip de cada nivel, este controle eh utilizado para quando a IN estah usando a clausula CHV.

			If (sfVldPReg (@aPreReg[1], @nHandle))
				cDelimit	:=	AllTrim (aDelimit[1])
				cBuffer		+=	""
				//
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Ha casos em que o delimitador eh so considerado no meio, ou so no inicio e fim, ou so no meio e fim, portanto foi criado a seguinte regra:                             ³
				//³A clausula (DEL) no INI devera ser criada na seguinte estrutura:                                                                                                       ³
				//³Ex: (DEL)|IMF, onde | eh o delimitador, I eh para gerar no incio de cada linha, M eh para gerar entre os campos de cada linha e F eh para gerar no final de cada linha.³
				//³Algumas formas de se utilizar:                                                                                                                                         ³
				//³(DEL)|MF                                                                                                                                                               ³
				//³(DEL)|M                                                                                                                                                                ³
				//³(DEL)|IMF                                                                                                                                                              ³
				//³(DEL)|IF                                                                                                                                                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (cFilDe#cFilAte)	//Somente para o Nivel 1, inicialmente resolver o caso do MANAD
					ConsoFil (aArqNew, cChaveCons, 1, aStru, aConteudo, cCmpGrvCon)
					DbSelectArea (aAlias[1])
					(aAlias[1])->(DbSkip ())
					Loop
				EndIf

				If (Len (cDelimit)>1)
					If ("I"$SubStr (cDelimit, 2))
						cBuffer	+=	SubStr (cDelimit, 1, 1)
					EndIf
				EndIf
				
				For nCntFor := 1 To Len(aStru[1])

					//bError := ErrorBlock({|e| Help(" ",1,"NORMAERRO3",,aAlias[1]+"->"+aStru[1][nCntFor][1]+"|"+aConteudo[1][nCntFor],3,1) })
					bError := ErrorBlock({|e| Help(2,"1","NORMAERRO3",aAlias[1]+"->"+aStru[1][nCntFor][1]+"|"+aConteudo[1][nCntFor]) })
					BEGIN SEQUENCE

				        uConteudo := &(aConteudo[1][nCntFor])

						Do Case
						Case ( aStru[1][nCntFor][2] == "N" )

							If ( uConteudo == Nil )
								uConteudo := 0
							EndIf

							If Empty (cMaskVlr) .Or. (aStru[1][nCntFor][4])==0
								uConteudo := NoRound(uConteudo*(10**(aStru[1][nCntFor][4])),aStru[1][nCntFor][4])
								//
								If (!Empty (aDelimit[1]))
									cBuffer += Iif (Empty (AllTrim (Str (uConteudo,aStru[1][nCntFor][3]))), "", AllTrim (Str (uConteudo,aStru[1][nCntFor][3])))
								Else
									cBuffer += StrZero(uConteudo,aStru[1][nCntFor][3])									
								EndIf
							Else
								cBuffer += AllTrim (Transform (uConteudo, cMaskVlr))
							EndIf

						Case ( aStru[1][nCntFor][2] == "D" )

							If ( uConteudo == Nil )
								uConteudo := dDataBase
							EndIf
							cBuffer += PadR(Dtos(uConteudo),aStru[1][nCntFor][3])

						Case ( aStru[1][nCntFor][2] == "C" )

							If ( uConteudo == Nil )
								uConteudo := ""
							EndIf

							If (!Empty (aDelimit[1]))
								cBuffer += AllTrim(uConteudo)
							Else   
								If !lXML .And. aStru[1][nCntFor][3]<>0
									cBuffer += PadR(uConteudo,aStru[1][nCntFor][3])
								Else                                                
									cBuffer += uConteudo
								Endif
							EndIf

						EndCase

					END SEQUENCE
					ErrorBlock(bError)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Ha casos em que o delimitador eh so considerado no meio, ou so no inicio e fim, ou so no meio e fim, portanto foi criado a seguinte regra:                             ³
					//³A clausula (DEL) no INI devera ser criada na seguinte estrutura:                                                                                                       ³
					//³Ex: (DEL)|IMF, onde | eh o delimitador, I eh para gerar no incio de cada linha, M eh para gerar entre os campos de cada linha e F eh para gerar no final de cada linha.³
					//³Algumas formas de se utilizar:                                                                                                                                         ³
					//³(DEL)|MF                                                                                                                                                               ³
					//³(DEL)|M                                                                                                                                                                ³
					//³(DEL)|IMF                                                                                                                                                              ³
					//³(DEL)|IF                                                                                                                                                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If (Len (cDelimit)>1)
						If (nCntFor==Len(aStru[1]))
							If ("F"$SubStr (cDelimit, 2))
								cBuffer	+=	SubStr (cDelimit, 1, 1)
							EndIf
						Else
							If ("M"$SubStr (cDelimit, 2))
								cBuffer	+=	SubStr (cDelimit, 1, 1)
							EndIf
						EndIf
					EndIf

				Next nCntFor

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Efetua a Gravacao da Linha                                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(cBuffer)
					FWrite(nHAndle,cBuffer+Chr(13)+Chr(10))
					If ( Ferror()!=0 )
						Help(" ",1,"NORMAERRO4")
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Incrementa o contador  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aEval(aContReg[1],{|x| &(x) })     	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³FIM DO PRIMEIRO NIVEL                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Len(aAlias)>=2
					If aAlias[2]<>"XXX"
						dbSelectArea(aAlias[2])
					EndIf
					aArea2 := GetArea()

					aEval(aPre[2],{|x| &(x) })

					If aAlias[2]<>"XXX"

						aChvNivel[2] := Len (aChv)>=2 .And. !Empty (aChv[2])
						While ( !Eof() )  .And. Iif (aChvNivel[2], &(aChv[2]), .T.)
							cBuffer := ""
							aSkipChv	:=	{.T., .T., .F.}	//Controle para execucao do skip de cada nivel, este controle eh utilizado para quando a IN estah usando a clausula CHV.
							If (sfVldPReg (@aPreReg[2], @nHandle))

								cDelimit	:=	AllTrim (aDelimit[2])
								If (Len (cDelimit)>1)
									If ("I"$SubStr (cDelimit, 2))
										cBuffer	+=	SubStr (cDelimit, 1, 1)
									EndIf
								EndIf

								For nCntFor := 1 To Len(aStru[2])
									//bError := ErrorBlock({|e| Help(" ",1,"NORMAERRO3",,aAlias[2]+"->"+aStru[2][nCntFor][1]+"|"+aConteudo[2][nCntFor],3,1) })
									bError := ErrorBlock({|e| Help(2,"2","NORMAERRO3",aAlias[2]+"->"+aStru[2][nCntFor][1]+"|"+aConteudo[2][nCntFor]) })
									BEGIN SEQUENCE
										uConteudo := &(aConteudo[2][nCntFor])
										Do Case
										Case ( aStru[2][nCntFor][2] == "N" )
											If ( uConteudo == Nil )
												uConteudo := 0
											EndIf

											If Empty (cMaskVlr) .Or. (aStru[2][nCntFor][4])==0
												uConteudo := NoRound(uConteudo*(10**(aStru[2][nCntFor][4])),aStru[2][nCntFor][4])
												If (!Empty (aDelimit[2]))
													cBuffer += Iif (Empty (AllTrim (Str (uConteudo,aStru[2][nCntFor][3]))), "", AllTrim (Str (uConteudo,aStru[2][nCntFor][3])))
												Else
													cBuffer += StrZero(uConteudo,aStru[2][nCntFor][3])
												EndIf
											Else
												cBuffer += AllTrim (Transform (uConteudo, cMaskVlr))
											EndIf

										Case ( aStru[2][nCntFor][2] == "D" )
											If ( uConteudo == Nil )
												uConteudo := dDataBase
											EndIf
											cBuffer += PadR(Dtos(uConteudo),aStru[2][nCntFor][3])
										Case ( aStru[2][nCntFor][2] == "C" )
											If ( uConteudo == Nil )
												uConteudo := ""
											EndIf
											If (!Empty (aDelimit[2]))
												cBuffer += AllTrim(uConteudo)
											Else   
												If !lXML .And. aStru[2][nCntFor][3]<>0
													cBuffer += PadR(uConteudo,aStru[2][nCntFor][3])
												Else                                                
													cBuffer += uConteudo
												Endif
											EndIf

										EndCase
									END SEQUENCE
									ErrorBlock(bError)

									If (Len (cDelimit)>1)
										If (nCntFor==Len(aStru[2]))
											If ("F"$SubStr (cDelimit, 2))
												cBuffer	+=	SubStr (cDelimit, 1, 1)
											EndIf
										Else
											If ("M"$SubStr (cDelimit, 2))
												cBuffer	+=	SubStr (cDelimit, 1, 1)
											EndIf
										EndIf
									EndIf

								Next nCntFor
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Efetua a Gravacao da Linha  nivel 2                                     ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If !Empty(cBuffer)
									FWrite(nHAndle,cBuffer+Chr(13)+Chr(10))
									If ( Ferror()!=0 )
										Help(" ",1,"NORMAERRO4")
									EndIf
								EndIf
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Incrementa o contador  ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aEval(aContReg[2],{|x| &(x) })
							EndIf	
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Inicio do nivel 3                    ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If Len(aAlias)==3
								dbSelectArea(aAlias[3])
								aArea3 := GetArea()
								aEval(aPre[3],{|x| &(x) })

								aChvNivel[3] := Len (aChv)>=3 .And. !Empty (aChv[3])
								While ( !Eof() ) .And. Iif (aChvNivel[3], &(aChv[3]), .T.)

									cBuffer := ""
									aSkipChv	:=	{.T., .T., .T.}	//Controle para execucao do skip de cada nivel, este controle eh utilizado para quando a IN estah usando a clausula CHV.

									If (sfVldPReg (@aPreReg[3], @nHandle))

										cDelimit	:=	AllTrim (aDelimit[3])
										If (Len (cDelimit)>1)
											If ("I"$SubStr (cDelimit, 2))
												cBuffer	+=	SubStr (cDelimit, 1, 1)
											EndIf
										EndIf

										For nCntFor := 1 To Len(aStru[3])
											//bError := ErrorBlock({|e| Help(" ",1,"NORMAERRO3",,aAlias[3]+"->"+aStru[3][nCntFor][1]+"|"+aConteudo[3][nCntFor],3,1) })
											bError := ErrorBlock({|e| Help(2,"3","NORMAERRO3",aAlias[3]+"->"+aStru[3][nCntFor][1]+"|"+aConteudo[3][nCntFor]) })
											BEGIN SEQUENCE
												uConteudo := &(aConteudo[3][nCntFor])
												Do Case
												Case ( aStru[3][nCntFor][2] == "N" )
													If ( uConteudo == Nil )
														uConteudo := 0
													EndIf

													If Empty (cMaskVlr) .Or. (aStru[3][nCntFor][4])==0
														uConteudo := NoRound(uConteudo*(10**(aStru[3][nCntFor][4])),aStru[3][nCntFor][4])
														If (!Empty (aDelimit[3]))
															cBuffer += Iif (Empty (AllTrim (Str (uConteudo,aStru[3][nCntFor][3]))), "", AllTrim (Str (uConteudo,aStru[3][nCntFor][3])))
														Else
															cBuffer += StrZero(uConteudo,aStru[3][nCntFor][3])
														EndIf
													Else
														cBuffer += AllTrim (Transform (uConteudo, cMaskVlr))
													EndIf

												Case ( aStru[3][nCntFor][2] == "D" )
													If ( uConteudo == Nil )
														uConteudo := dDataBase
													EndIf
													cBuffer += PadR(Dtos(uConteudo),aStru[3][nCntFor][3])
												Case ( aStru[3][nCntFor][2] == "C" )
													If ( uConteudo == Nil )
														uConteudo := ""
													EndIf
													If (!Empty (aDelimit[3]))
														cBuffer += AllTrim(uConteudo)
													Else   
														If !lXML .And. aStru[3][nCntFor][3]<>0
															cBuffer += PadR(uConteudo,aStru[3][nCntFor][3])
														Else                                                
															cBuffer += uConteudo
														Endif
													EndIf
													
												EndCase
											END SEQUENCE
											ErrorBlock(bError)

											If (Len (cDelimit)>1)
												If (nCntFor==Len(aStru[3]))
													If ("F"$SubStr (cDelimit, 2))
														cBuffer	+=	SubStr (cDelimit, 1, 1)
													EndIf
												Else
													If ("M"$SubStr (cDelimit, 2))
														cBuffer	+=	SubStr (cDelimit, 1, 1)
													EndIf
												EndIf
											EndIf

										Next nCntFor
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Efetua a Gravacao da Linha  nivel 3                                     ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										If !Empty(cBuffer)
											FWrite(nHAndle,cBuffer+Chr(13)+Chr(10))
											If ( Ferror()!=0 )
												Help(" ",1,"NORMAERRO4")
											EndIf
										EndIf
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Incrementa o contador  ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										aEval(aContReg[3],{|x| &(x) })
									EndIf	
									aEval(aPosReg[3],{|x| &(x) })
									dbSelectArea(aAlias[3])
									dbSkip()
								EndDo
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Efetua o Pos-Processamento do nivel 3         ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aEval(aPos[3],{|x| &(x) })
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Efetua o INI-Processamento do nivel 3         ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aEval(aINI[3],{|x| ProcIni(x,nHAndle,@cTrab,cDir,cMaskVlr,lXml,aProcFil) })
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Esta condicao se deve quando estiver utilizando a clausula (CHV), pois nao devo       ³
								//³   retornar a Area salva antes do while, pois quando estiver utilizando esta clausula ³
								//³   e sair do while jah estarah posicionado no proximo registro que deverah ser pro-   ³
								//³   cessado novamente desde o nivel anterior, ou seja, neste caso, nivel 2.            ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If !aChvNivel[3]
									RestArea(aArea3)
								EndIf
							EndIf
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Fim do nivel 3         ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If Len(aArq)>2
								If Len(aArq[3]) >= 1 .And. !Empty(aArq[3][1])
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Fecha e efetua a gravacao por bloco ³		
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									FClose(nHAndle)		
									// Caso seja necessario utilizar alguma informacao lancada em tempo de execucao no nome do arquivo, sera necessario gravar em um _aTotal
									If ("_ATOTAL["$Upper(aArq[3][1]))
										aArq[3][1]	:=	&(aArq[3][1])
									EndIf
									Ferase(cDir+aArq[3][1])
									__CopyFIle(cTrab,cDir+aArq[3][1])
									Ferase(cTrab)
									cTrab	:= CriaTrab(,.F.)+".TXT"
									nHAndle  := FCreate(cTrab,0)
								EndIf						   	
							EndIf
							aEval(aPosReg[2],{|x| &(x) })
							dbSelectArea(aAlias[2])
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Tratamento para quando estiver utilizando a clausula (CHV) (condicao para o while).        ³
							//³OBS: Nao precisarei dar SKIP novamente quando sair do terceiro NIVEL que tenha             ³
							//³         o controle pela clausula (CHV), pois jah estara no proximo registro e nao deverah ³
							//³         dar o SKIP novamente e sim voltar e processar o registro atual desde o nivel ante-³
							//³         rior, ou seja, neste caso o nivel 2                                               ³
							//³OBS 2: A condicao abaixo determina NAO serah dado SKIP quando possuir a clausula CHV no    ³
							//³         bloco em execucao, quando o alias do nivel 2 for igual ao alias do nivel 3 e quan-³
							//³         estiver executado o while do nivel 3, onde jah foi executado o SKIP e a tabela jah³
							//³         jah saiu do while com SKIP.                                                       ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If !(aChvNivel[3] .And. Len (aAlias)>=3 .And. aAlias[2]==aAlias[3] .And. aSkipChv[3])
								dbSkip()
							EndIf
						EndDo
					Else
						cBuffer := ""
						If (sfVldPReg(@aPreReg[2], @nHandle))

							cDelimit	:=	AllTrim (aDelimit[2])
							If (Len (cDelimit)>1)
								If ("I"$SubStr (cDelimit, 2))
									cBuffer	+=	SubStr (cDelimit, 1, 1)
								EndIf
							EndIf				
							For nCntFor := 1 To Len(aStru[2])
								//bError := ErrorBlock({|e| Help(" ",1,"NORMAERRO3",,aAlias[2]+"->"+aStru[2][nCntFor][2]+"|"+aConteudo[2][nCntFor],3,1) })
								bError := ErrorBlock({|e| Help(2,"4","NORMAERRO3",aAlias[2]+"->"+aStru[2][nCntFor][2]+"|"+aConteudo[2][nCntFor]) })
								BEGIN SEQUENCE			
									uConteudo := &(aConteudo[2][nCntFor])			
									Do Case
									Case ( aStru[2][nCntFor][2] == "N" )					
										If ( uConteudo == Nil )
											uConteudo := 0
										EndIf

										If Empty (cMaskVlr) .Or. (aStru[2][nCntFor][4])==0
											uConteudo := NoRound(uConteudo*(10**(aStru[2][nCntFor][4])),aStru[2][nCntFor][4])
											If (!Empty (aDelimit[2]))
												cBuffer += Iif (Empty (AllTrim (Str (uConteudo,aStru[2][nCntFor][3]))), "", AllTrim (Str (uConteudo,aStru[2][nCntFor][3])))
											Else
												cBuffer += StrZero(uConteudo,aStru[2][nCntFor][3])
											EndIf
										Else
											cBuffer += AllTrim (Transform (uConteudo, cMaskVlr))
										EndIf

									Case ( aStru[2][nCntFor][2] == "D" )
										If ( uConteudo == Nil )
											uConteudo := dDataBase
										EndIf
										cBuffer += PadR(Dtos(uConteudo),aStru[2][nCntFor][3])
									Case ( aStru[2][nCntFor][2] == "C" )
										If ( uConteudo == Nil )
											uConteudo := ""
										EndIf
										If (!Empty (aDelimit[2])) .Or. Empty(uConteudo)
											cBuffer += AllTrim (uConteudo)
										Else
											cBuffer += PadR(uConteudo,aStru[2][nCntFor][3])
										EndIf
									EndCase
								END SEQUENCE
								ErrorBlock(bError)

								If (Len(cDelimit)>1)
									If (nCntFor==Len(aStru[2]))
										If ("F"$SubStr (cDelimit, 2))
											cBuffer	+=	SubStr (cDelimit, 1, 1)
										EndIf
									Else
										If ("M"$SubStr (cDelimit, 2))
											cBuffer	+=	SubStr (cDelimit, 1, 1)
										EndIf
									EndIf
								EndIf

							Next nCntFor
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Efetua a Gravacao da Linha                                              ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If !Empty(cBuffer)
								If ("TOP"$aOrd[2])
									cBufferFim += "T"+cBuffer
								ElseIf ("BOT"$aOrd[2])
									cBufferFim += "B"+cBuffer
								Else
									FWrite(nHAndle,cBuffer+Chr(13)+Chr(10))
									If ( Ferror()!=0 )
										Help(" ",1,"NORMAERRO4")
									EndIf
								EndIf
							EndIf
							aEval(aPosReg[2],{|x| &(x) })
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Incrementa o contador  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aEval(aContReg[2],{|x| &(x) })     			
						EndIf					
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Efetua o Pos-Processamento do nivel 2         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aEval(aPos[2],{|x| &(x) })
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Efetua o INI-Processamento do nivel 2         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aEval(aINI[2],{|x| ProcIni(x,nHAndle,@cTrab,cDir,cMaskVlr,lXml,aProcFil) })
					
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Esta condicao se deve quando estiver utilizando a clausula (CHV), pois nao devo       ³
					//³   retornar a Area salva antes do while, pois quando estiver utilizando esta clausula ³
					//³   e sair do while jah estarah posicionado no proximo registro que deverah ser pro-   ³
					//³   cessado novamente desde o nivel anterior, ou seja, neste caso, nivel 1.            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !(aChvNivel[2])
						RestArea(aArea2)
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Fim do nivel 2         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Len(aArq)>=2
					If Len(aArq[2]) >= 1 .And. !Empty(aArq[2][1])
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Fecha e efetua a gravacao por bloco ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						FClose(nHAndle)
						If ("_ATOTAL["$Upper(aArq[2][1]))
							aArq[2][1]	:=	&(aArq[2][1])
						EndIf		
						Ferase(cDir+aArq[2][1])
						__CopyFIle(cTrab,cDir+aArq[2][1])
						Ferase(cTrab)
						cTrab	:= CriaTrab(,.F.)+".TXT"
						nHAndle  := FCreate(cTrab,0)
					EndIf				   	
				EndIf
				aEval(aPosReg[1],{|x| &(x) })	
			EndIf

			dbSelectArea(aAlias[1])
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para quando estiver utilizando a clausula (CHV) (condicao para o while).        ³
			//³OBS: Nao precisarei dar SKIP novamente quando sair do terceiro/segundo NIVEL que tenha     ³
			//³         o controle pela clausula (CHV), pois jah estarah no proximo registro e nao deverah³
			//³         dar o SKIP novamente e sim voltar e processar o registro atual desde o nivel ante-³
			//³         rior, ou seja, neste caso o nivel 1                                               ³
			//³OBS 2: A condicao abaixo determina NAO serah dado SKIP quando possuir a clausula CHV no    ³
			//³         bloco em execucao, quando o alias do nivel 1 for igual ao alias do nivel 2 e quan-³
			//³         estiver executado o while do nivel 2, onde jah foi executado o SKIP e a tabela jah³
			//³         jah saiu do while com SKIP.                                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !(aChvNivel[2] .And. Len (aAlias)>=2 .And. aAlias[1]==aAlias[2] .And. aSkipChv[2])
				dbSkip()
			EndIf
		EndDo
	Else
		cBuffer := ""
		If (sfVldPReg(@aPreReg[1], @nHandle))

			cDelimit	:=	AllTrim (aDelimit[1])
			If (Len (cDelimit)>1)
				If ("I"$SubStr (cDelimit, 2))
					cBuffer	+=	SubStr (cDelimit, 1, 1)
				EndIf
			EndIf

			For nCntFor := 1 To Len(aStru[1])
				//bError := ErrorBlock({|e| Help(" ",1,"NORMAERRO3",,aAlias[1]+"->"+aStru[1][nCntFor][1]+"|"+aConteudo[1][nCntFor],3,1) })
				bError := ErrorBlock({|e| Help(2,"5","NORMAERRO3",aAlias[1]+"->"+aStru[1][nCntFor][1]+"|"+aConteudo[1][nCntFor]) })
				BEGIN SEQUENCE			
					uConteudo := &(aConteudo[1][nCntFor])			
					Do Case
					Case ( aStru[1][nCntFor][2] == "N" )					
						If ( uConteudo == Nil )
							uConteudo := 0
						EndIf

						If Empty (cMaskVlr) .Or. (aStru[1][nCntFor][4])==0
							uConteudo := NoRound(uConteudo*(10**(aStru[1][nCntFor][4])),aStru[1][nCntFor][4])
							If (!Empty (aDelimit[1]))
								cBuffer += Iif (Empty (AllTrim (Str (uConteudo,aStru[1][nCntFor][3]))), "", AllTrim (Str (uConteudo,aStru[1][nCntFor][3])))
							Else
								cBuffer += StrZero(uConteudo,aStru[1][nCntFor][3])
							EndIf
						Else
							cBuffer += AllTrim (Transform (uConteudo, cMaskVlr))
						EndIf

					Case ( aStru[1][nCntFor][2] == "D" )
						If ( uConteudo == Nil )
							uConteudo := dDataBase
						EndIf
						cBuffer += PadR(Dtos(uConteudo),aStru[1][nCntFor][3])
					Case ( aStru[1][nCntFor][2] == "C" )
						If ( uConteudo == Nil )
							uConteudo := ""
						EndIf						
						If (!Empty (aDelimit[1]))
							cBuffer += AllTrim (uConteudo)
						Else
							If !lXML .And. aStru[1][nCntFor][3]<>0
								cBuffer += PadR(uConteudo,aStru[1][nCntFor][3])
							Else                                                
								cBuffer += uConteudo
							Endif
						EndIf
					EndCase
				END SEQUENCE
				ErrorBlock(bError)

				If (Len(cDelimit)>1)
					If (nCntFor==Len(aStru[1]))
						If ("F"$SubStr (cDelimit, 2))
							cBuffer	+=	SubStr (cDelimit, 1, 1)
						EndIf
					Else
						If ("M"$SubStr (cDelimit, 2))
							cBuffer	+=	SubStr (cDelimit, 1, 1)
						EndIf
					EndIf
				EndIf

			Next nCntFor
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetua a Gravacao da Linha                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cBuffer)
				If ("TOP"$aOrd[1])
					cBufferFim += "T"+cBuffer
				ElseIf ("BOT"$aOrd[1])
					cBufferFim += "B"+cBuffer
				Else
					FWrite(nHAndle,cBuffer+Chr(13)+Chr(10))
					If ( Ferror()!=0 )
						Help(" ",1,"NORMAERRO4")
					EndIf
				EndIf
			EndIf
			aEval(aPosReg[1],{|x| &(x) })
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Incrementa o contador  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aEval(aContReg[1],{|x| &(x) })     			
		EndIf
	EndIf
	//
	XX2->(DbSkip ())
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a integridade da rotina                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//RestArea(aAreaSm0) //DANIEL
cFilAnt	:=	cFilBack
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua o Pos-Processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aPos[1],{|x| &(x) })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua o INI-Processamento do nivel 1         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aINI[1],{|x| ProcIni(x,nHAndle,@cTrab,cDir,cMaskVlr,lXml,aProcFil) })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura demais areas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea1)
RestArea(aArea)

If (cFilDe#cFilAte)		
	GeroConso (nHAndle, aDelimit, aStru, aArqNew, aAlias, aConteudo, aPosReg, aContReg, cMaskVlr)
	TrbConso (2,,,, aArqNew)
EndIf

If Len(aArq) >= 1
	If Len(aArq[1]) >= 1  .And. !Empty(aArq[1][1])
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Fecha e efetua a gravacao por bloco ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FClose(nHAndle)
		// Caso seja necessario utilizar alguma informacao lancada em tempo de execucao no nome do arquivo, sera necessario gravar em um _aTotal
		If ("_ATOTAL["$Upper(aArq[1][1]))
			aArq[1][1]	:=	&(aArq[1][1])
		EndIf		
		Ferase(cDir+aArq[1][1])
		__CopyFile(cTrab,cDir+aArq[1][1])
		Ferase(cTrab)
		cTrab	:= CriaTrab(,.F.)+".TXT"
		nHAndle  := FCreate(cTrab,0)
	EndIf	
EndIf

Return(cBufferFim)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcion   ³ProcIni   ³ Autor ³ Daniel A.M.Moreira    ³ Data ³20/08/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa a Clausula INI                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


Static Function ProcIni(cIniName,nHAndle,cTrab,cDir,cMaskVlr,lXml,aProcFil)

Local 	aNorma := {}                                        

Default aProcFil := {.F.,cFilAnt}

If ( !Empty(cIniName) )
	aNorma := ReadNorma(cIniName)
	aEval(aNorma,{|x| RegNorma(x,nHAndle,@cTrab,cDir,cMaskVlr,lXml,aProcFil) })
EndIf

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FsPrdInv  ³ Autor ³ Eduardo Riera         ³ Data ³15/01/2003  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo do saldo em estoque no ultimo inventario          	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ExpC1: Codigo do produto                                    	³±±
±±³          ³ExpL2: Indica se o saldo em/de terceiro deve ser por CNPJ     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA [.][1] Quantidade do Produto                             ³±±
±±³          ³     [.][2] Valor do Produto                                  ³±±
±±³          ³     [.][3] 1 - Nosso:2-De terceiros;3-Em terceiros           ³±±
±±³          ³     [.][4] Tipo(C/F)+Codigo de Cliente/Fornecedor            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FsPrdInv(cCodPro,lCliFor,dUltFec)

Local aArea     := GetArea()
Local aSaldo    :={}
Local aRetorno  := {}
Local cQuery    :=""
Local cAliasSB9 := "SB9"
Local lQuery    := .F.
Local nX        := 0
Local nY        := 0

Default dUltFec := SuperGetMv("MV_ULMES")

dbSelectArea("SB9")
dbSetOrder(1)

#IFDEF TOP  
	If TcSrvType()<>"AS/400"
		lQuery := .T.
	Endif
#ENDIF

If lQuery
	cAliasSB9 := "FSPRDINV"
	cQuery := "SELECT B9_FILIAL,B9_COD,B9_LOCAL,B9_QINI,B9_VINI1,B9_DATA "
	cQuery += "FROM "+RetSqlName("SB9")+" SB9 "
	cQuery += "WHERE SB9.B9_FILIAL='"+xFilial("SB9")+"' AND "
	cQuery += "SB9.B9_COD='"+cCodPro+"' AND "
	cQuery += "SB9.B9_DATA='"+Dtos(dUltFec)+"' AND "
	cQuery += "SB9.D_E_L_E_T_=' ' "
	cQuery += "ORDER BY "+SqlOrder(SB9->(IndexKey()))

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSB9)
	TcSetField(cAliasSB9,"B9_DATA","D",8,0)
	TcSetField(cAliasSB9,"B9_QINI","N",TamSx3("B9_QINI")[1],TamSx3("B9_QINI")[2])
	TcSetField(cAliasSB9,"B9_VINI1","N",TamSx3("B9_VINI1")[1],TamSx3("B9_VINI1")[2])
Else
	MsSeek(xFilial("SB9")+cCodPro)
EndIf  
	
While (!Eof() .And. (cAliasSB9)->B9_FILIAL == xFilial("SB9") .And.;
		(cAliasSB9)->B9_COD == cCodPro )

	If (cAliasSB9)->B9_DATA == dUltFec
		aRetorno := {(cAliasSB9)->B9_QINI,(cAliasSB9)->B9_VINI1}
		nY := aScan(aSaldo,{|x| x[3] == 1 .And. x[4]==""})
		If nY==0
			aadd(aSaldo,{aRetorno[1],aRetorno[2],1,""})
		Else
			aSaldo[nY][1] += aRetorno[1]
			aSaldo[nY][2] += aRetorno[2]
			aSaldo[nY][3] := 1
			aSaldo[nY][4] := ""
		EndIf
		aRetorno := SaldoTerc(cCodPro,(cAliasSB9)->B9_LOCAL,"T",dUltFec,(cAliasSB9)->B9_LOCAL,lCliFor) //De terceiro
		If lCliFor
			For nX := 1 To Len(aRetorno)
				nY := aScan(aSaldo,{|x| x[3] == 2 .And. x[4]==aRetorno[nX][1]})
				If nY==0
					aadd(aSaldo,{aRetorno[nX][2],aRetorno[nX][3],2,aRetorno[nX][1]})
				Else
					aSaldo[nY][1] += aRetorno[nX][2]
					aSaldo[nY][2] += aRetorno[nX][3]
					aSaldo[nY][3] := 2
					aSaldo[nY][4] := aRetorno[nX][1]
				EndIf
			Next nX
		Else
			nY := aScan(aSaldo,{|x| x[3] == 2 })
			If nY == 0
				aadd(aSaldo,{aRetorno[1],aRetorno[2],2,""})
			Else
				aSaldo[nY][1] += aRetorno[1]
				aSaldo[nY][2] += aRetorno[2]
			EndIf
		EndIf
		aRetorno := SaldoTerc(cCodPro,(cAliasSB9)->B9_LOCAL,"D",dUltFec,(cAliasSB9)->B9_LOCAL,lCliFor) //Em terceiro
		If lCliFor
			For nX := 1 To Len(aRetorno)
				nY := aScan(aSaldo,{|x| x[3] == 3 .And. x[4]==aRetorno[nX][1]})
				If nY==0
					aadd(aSaldo,{aRetorno[nX][2],aRetorno[nX][3],3,aRetorno[nX][1]})
				Else
					aSaldo[nY][1] += aRetorno[nX][2]
					aSaldo[nY][2] += aRetorno[nX][3]
					aSaldo[nY][3] := 3
					aSaldo[nY][4] := aRetorno[nX][1]
				EndIf
			Next nX
		Else
			nY := aScan(aSaldo,{|x| x[3] == 3 })
			If nY == 0
				aadd(aSaldo,{aRetorno[1],aRetorno[2],3,""})
			Else
				aSaldo[nY][1] += aRetorno[1]
				aSaldo[nY][2] += aRetorno[2]
			EndIf
		EndIf
	EndIf
	dbSelectArea(cAliasSB9)
	dbSkip()
EndDo
If lQuery
	dbSelectArea(cAliasSB9)
	dbCloseArea()
	dbSelectArea("SB9")
EndIf
If Empty(aSaldo)
	aSaldo := {{0,0,1,""},{0,0,2,""},{0,0,3,""}}
EndIf
RestArea(aArea)
Return(aSaldo)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FsEstInv  ³ Autor ³ Eduardo Riera         ³ Data ³15/01/2003  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo do saldo em estoque no ultimo inventario          	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ExpA1: [1] Alias do Arquivo                                   ³±±
±±³          ³       [2] Nome do arquivo fisico                             ³±±
±±³          ³ExpN2: [1] Para Inicializacao                                 ³±±
±±³          ³       [2] Para finalizacao                                   ³±±
±±³          ³ExpL3: Indica se o saldo em/de terceiro deve ser por CNPJ     ³±±
±±³          ³ExpL4: Indica se os produtos sem saldo devem ser registrados  ³±±
±±³          ³ExpD5: Data de fechamento do estoque a ser considerada        ³±±
±±³          ³ExpL6: Indica se a codificação deve ser feita por NCM         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Arquivo no formato:                                           ³±±
±±³          ³     CODIGO  C 15   Codigo do Produto                         ³±±
±±³          ³     UM      C 02   Unidade de Medida                         ³±±
±±³          ³     SITUACA C 01   1-Proprio;2=Em Terceiro;3=De Terceiro     ³±±
±±³          ³     QUANT   N 19 3 Quantidade                                ³±±
±±³          ³     CUSTO   N 19 3 Custo Total                               ³±±
±±³          ³     CNPJ    C 14 0 CNPJ  (Ver parametro ExpL3)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FsEstInv(aAlias,nTipo,lCliFor,lMovimen,dUltFec,lNCM,lST,lSelB5,cFiltraB5,aNFsProc,aProcCod,cFiltraB1)

Local aCampos   := {}
Local aSaldo    := {}
Local aTam		:= {}
Local cAliasSB1 := "SB1"
Local cQuery    := ""
Local cCNPJ     := ""
Local cInsc 	:= ""
Local cUf	  	:= ""
Local lQuery    := .F.
Local lCodPro   := .F.
Local nX        := 0
Local cMvEstado := GetMv("MV_ESTADO")
Local cAliasNCM := ""
Local cArqNCM   := ""
Local cNome		:= ""
Local cCodNome	:= ""
Local aUltMov	:= {}
Local cCodInv	:= GetNewPar("MV_CODINV","")
Local lA950PRD	:= Existblock("A950PRD")
Local aICMS		:= {}
Local l88STMG	:= GetNewPar("MV_88STMG",.F.)
Local c88Ind	:= ""

#IFDEF TOP
	Local aStru     := {}
#ELSE
	Local c88Chave	:= ""
	Local c88Filtro	:= ""
	Local cIndSB6   := ""
	Local cChave    := ""
#ENDIF

Local lRgEspSt	:= GetNewPar("MV_RGESPST",.F.)
Local lUsaSFT	:= AliasInDic("SFT") .And. SFT->(FieldPos("FT_RGESPST")) > 0

DEFAULT lCliFor 	:= .F.
DEFAULT lMovimen	:= .T.
DEFAULT dUltFec 	:= SuperGetMV("MV_ULMES")
DEFAULT lNCM    	:= .F.
DEFAULT lST			:= .F.
DEFAULT lSelB5		:= .F.
DEFAULT cFiltraB5	:= ""
DEFAULT cFiltraB1	:= ""
DEFAULT	aNFsProc	:= {}
DEFAULT	aProcCod	:= {}

If !Empty(cFiltraB5) 
	lSelB5 := .T.
Endif                                                                           

If nTipo==1

	If l88STMG
		#IFNDEF TOP
			dbSelectArea("SD1")
			c88Ind		:=	CriaTrab(NIL,.F.)
			c88Chave	:=	"D1_NFORI+D1_SERIORI+D1_ITEMORI"
			c88Filtro	:=	"D1_FILIAL == '" + xFilial("SD1") + "' .And. "
			If !lRgEspSt
				c88Filtro	+=	"D1_TIPO $ 'P/I/C' .And. D1_ICMSRET > 0 .And. Dtos(D1_DTDIGIT) < '" + Dtos(dUltFec) + "'"
			Else
				c88Filtro	+=	"D1_TIPO $ 'P/I/C' .And. Dtos(D1_DTDIGIT) < '" + Dtos(dUltFec) + "'"
			Endif
			IndRegua("SD1",c88Ind,c88Chave,,c88Filtro,Nil,.F.)
			dbClearIndex()	
			RetIndex("SD1")
			dbSetIndex(c88Ind+OrdBagExt())
			dbSetOrder(1)
		#ENDIF
	Endif

	PRIVATE nIndSb6 := 0
	#IFNDEF TOP
		dbSelectArea("SB6")
		cIndSB6 := CriaTrab(Nil,.F.)
		cChave := "B6_FILIAL+B6_PRODUTO+B6_LOCAL+B6_TIPO+DTOS(B6_DTDIGIT)"
		cQuery := 'B6_FILIAL="'+xFilial("SB6")+'" .And. DtoS(B6_DTDIGIT)<="'+Dtos(dUltFec)+'"'
		IndRegua("SB6",cIndSB6,cChave,,cQuery,Nil,.F.)
		nIndSB6:=RetIndex("SB6")
		dbSetIndex(cIndSB6+OrdBagExt())
		dbSetOrder(nIndSB6 + 1)
		dbGoTop()
	#ENDIF

	aadd(aCampos,{"CODIGO" ,"C",15,0})
	aadd(aCampos,{"CODPRD" ,"C",15,0})
	aadd(aCampos,{"NCM"    ,"C",14,0})
	aadd(aCampos,{"UM"     ,"C",02,0})
	aadd(aCampos,{"SITUACA","C",01,0})
	aadd(aCampos,{"QUANT"  ,"N",19,3})
	aadd(aCampos,{"CUSTO"  ,"N",19,3})
	aadd(aCampos,{"CNPJ"   ,"C",14,0})
	aTam:=TamSX3("A2_INSCR")
	aadd(aCampos,{"INSCR"  ,"C",aTam[1],0})
	aadd(aCampos,{"UF"     ,"C",02,0})
	aadd(aCampos,{"NOME"   ,"C",40,0})
	aadd(aCampos,{"CODNOME","C",06,0})
	aadd(aCampos,{"BASEST" ,"N",14,2})
	aadd(aCampos,{"VALST"  ,"N",14,2})
	aadd(aCampos,{"VALICMS","N",14,2})	//Valor do ICMS Operacao Propria
	aadd(aCampos,{"ICMSRET","N",14,2})	//Valor do ICMS ST
	aadd(aCampos,{"ALIQST" ,"N",05,2})
	aadd(aCampos,{"CODINV" ,"C",01,0})		//Campo utilizado pelo o SEF-PE
	aadd(aCampos,{"TIPO"   ,"C",TamSX3("B1_TIPO")[1],0}) //Campo com o tipo do produto
	aadd(aCampos,{"DESC_PRD" ,"C",50,0})	//Descricao produto
	aadd(aCampos,{"CLASSFIS" ,"C",02,0})	//Classificacao Fiscal
	aAlias[2] := CriaTrab(aCampos,.T.)
	dbUseArea(.T.,__LocalDrive,aAlias[2],aAlias[1],.F.,.F.)

	dbSelectArea("SB1")
	dbSetOrder(1)
	#IFDEF TOP
		aStru     := SB1->(dbStruct())
		cAliasSB1 := "FSESTINV"
		lQuery    := .T.

		cQuery := "SELECT B1_FILIAL, B1_TIPO, B1_COD, B1_DESC, B1_UM, B1_POSIPI, B1_PICMENT, B1_PICM, B1_CLASFIS, B1_CODBAR "
		cQuery += "FROM "+RetSqlName("SB1")+" SB1 "               
		If lSelB5
			cQuery += " , "+RetSqlName("SB5")+" SB5 "               
		Endif
		cQuery += "WHERE SB1.B1_FILIAL='"+xFilial("SB1")+"' AND "
		cQuery += "SB1.D_E_L_E_T_=' ' "
		If lSelB5
			cQuery += " AND SB5.B5_FILIAL = '"+xFilial("SB5")+"'"
			cQuery += " AND SB5.B5_COD = SB1.B1_COD "
			cQuery += " AND SB5.D_E_L_E_T_=' ' "
		Endif
		If !Empty(cFiltraB5)			
			cQuery += cFiltraB5 + ' ' 
		Endif
		
		cQuery += "ORDER BY "+SqlOrder(SB1->(IndexKey()))

		cQuery := ChangeQuery(cQuery)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSB1)

		For nX := 1 To Len(aStru)
			If aStru[nX][2] <> "C"
				TcSetField(cAliasSB1,aStru[nX][1],aStru[nX][2],aStru[nX][3],aStru[nX][4])
			EndIf
		Next nX

	#ELSE
		MsSeek(xFilial("SB1"))
	#ENDIF
	While !Eof() .And. (cAliasSB1)->B1_FILIAL == xFilial("SB1")

		If !Empty(cFiltraB1) .And. !(cAliasSB1)->B1_TIPO $cFiltraB1 
			(cAliasSB1)->(dbSkip())
			Loop
		EndIf		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se devera ser considerado o SB5 na geracao do estoque³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lSelB5 .And. !lQuery
			SB5->(dbSetOrder(1))
			If !(SB5->(dbSeek(xFilial("SB5")+(cAliasSB1)->B1_COD)))
				(cAliasSB1)->(dbSkip())
				Loop
			Endif
			If !Empty(cFiltraB5)
				If !(&cFiltraB5)
					(cAliasSB1)->(dbSkip())
					Loop
				Endif
			Endif
		Endif
			
		If !lCodPro .And. Len(AllTrim((cAliasSB1)->B1_COD))==15 .And. !lA950PRD
			lCodPro := .T.
		EndIf

		aSaldo := FsPrdInv((cAliasSB1)->B1_COD,lCliFor,dUltFec)

		For nX := 1 To Len(aSaldo)
			If aSaldo[nX][1]<>0 .Or. aSaldo[nX][3]==1
				If !Empty(aSaldo[nX][4])
					If SubStr(aSaldo[nX][4],1,1)=="C"
						dbSelectArea("SA1")
						dbSetOrder(1)
						MsSeek(xFilial("SA1")+SubStr(aSaldo[nX][4],2))
						cCNPJ 		:= SA1->A1_CGC
						cInsc 		:= SA1->A1_INSCR
						cUf	  		:= SA1->A1_EST
						cNome		:= SubStr(SA1->A1_NOME,1,40)
						cCodNome 	:= SA1->A1_COD
					Else
						dbSelectArea("SA2")
						dbSetOrder(1)
						MsSeek(xFilial("SA2")+SubStr(aSaldo[nX][4],2))
						cCNPJ		:= SA2->A2_CGC
						cInsc 		:= SA2->A2_INSCR
						cUf	  		:= SA2->A2_EST
						cNome 		:= SubStr(SA2->A2_NOME,1,40)
						cCodNome 	:= SA1->A1_COD
					EndIf
				Else
					cCNPJ := SM0->M0_CGC
					cINSC := SM0->M0_INSC
					cUf	  := cMvEstado
				EndIf

				If lMovimen
					RecLock(aAlias[1],.T.)
					(aAlias[1])->DESC_PRD := (cAliasSB1)->B1_DESC
					(aAlias[1])->CODIGO := IIf(lA950PRD,Execblock("A950PRD",.F.,.F.,{cAliasSB1}),(cAliasSB1)->B1_COD)
					(aAlias[1])->CODPRD := (cAliasSB1)->B1_COD
					(aAlias[1])->UM     := (cAliasSB1)->B1_UM
					(aAlias[1])->SITUACA:= StrZero(aSaldo[nX][3],1)
					(aAlias[1])->QUANT  := aSaldo[nX][1]
					(aAlias[1])->CUSTO  := aSaldo[nX][2]
					(aAlias[1])->CNPJ   := cCNPJ
					(aAlias[1])->INSCR  := cINSC
					(aAlias[1])->UF   	 := cUF
					(aAlias[1])->NCM   	 := (cAliasSB1)->B1_POSIPI
					(aAlias[1])->NOME  	 := cNome
					(aAlias[1])->CODNOME := cCodNome
					(aAlias[1])->TIPO	:= (cAliasSB1)->B1_TIPO
					If At((cAliasSB1)->B1_TIPO+"=",cCodInv) > 0
						(aAlias[1])->CODINV := Substr(cCodInv,At((cAliasSB1)->B1_TIPO+"=",cCodInv)+3,1)
					Else
						(aAlias[1])->CODINV := "1"	//Mercadorias
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica o valor do ICMS Subst. Tributaria da ultima entrada, de acordo com o parametro³
					//³Apenas para os produtos que possuem a aliquota do ICMS ST entrada em seu cadastro.     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lST .And. ((!lRgEspSt .And. (cAliasSB1)->B1_PICMENT > 0) .Or. lRgEspSt)
						aICMS := RetTotICMS((cAliasSB1)->B1_COD,dUltFec,aSaldo[nX][1],c88Ind,@aNFsProc,lRgEspSt,lUsaSFT)
						Aadd(aProcCod,(cAliasSB1)->B1_COD)
						(aAlias[1])->VALICMS := aICMS[1]	//ICMS Proprio
						(aAlias[1])->ICMSRET := aICMS[2]	//ICMS ST
					Endif
					(aAlias[1])->CLASSFIS	:= (cAliasSB1)->B1_CLASFIS
					MsUnLock()
				Else
					If aSaldo[nX][1]>0 .And. aSaldo[nX][2]>0
						RecLock(aAlias[1],.T.)
						(aAlias[1])->DESC_PRD := (cAliasSB1)->B1_DESC
						(aAlias[1])->CODIGO := IIf(lA950PRD,Execblock("A950PRD",.F.,.F.,{cAliasSB1}),(cAliasSB1)->B1_COD)
						(aAlias[1])->CODPRD := (cAliasSB1)->B1_COD
						(aAlias[1])->UM     := (cAliasSB1)->B1_UM
						(aAlias[1])->SITUACA:= StrZero(aSaldo[nX][3],1)
						(aAlias[1])->QUANT  := aSaldo[nX][1]
						(aAlias[1])->CUSTO  := aSaldo[nX][2]
						(aAlias[1])->CNPJ   := cCNPJ
						(aAlias[1])->INSCR  := cINSC
						(aAlias[1])->UF   	 := cUF
						(aAlias[1])->NCM     := (cAliasSB1)->B1_POSIPI
						(aAlias[1])->NOME  	  := cNome
						(aAlias[1])->CODNOME := cCodNome
						(aAlias[1])->TIPO	:= (cAliasSB1)->B1_TIPO
						If At((cAliasSB1)->B1_TIPO+"=",cCodInv) > 0
							(aAlias[1])->CODINV := Substr(cCodInv,At((cAliasSB1)->B1_TIPO+"=",cCodInv)+3,1)
						Else
							(aAlias[1])->CODINV := "1"	//Mercadorias
						Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica o valor do ICMS Subst. Tributaria da ultima entrada, de acordo com o parametro³
						//³Apenas para os produtos que possuem a aliquota do ICMS ST entrada em seu cadastro.     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lST .And. ((!lRgEspSt .And. (cAliasSB1)->B1_PICMENT > 0) .Or. lRgEspSt)
							aICMS := RetTotICMS((cAliasSB1)->B1_COD,dUltFec,aSaldo[nX][1],c88Ind,@aNFsProc,lRgEspSt,lUsaSFT)
							Aadd(aProcCod,(cAliasSB1)->B1_COD)
							(aAlias[1])->VALICMS := aICMS[1]	//ICMS Proprio
							(aAlias[1])->ICMSRET := aICMS[2]	//ICMS ST							
						Endif
						(aAlias[1])->CLASSFIS	:= (cAliasSB1)->B1_CLASFIS
						MsUnLock()
					Endif
				Endif
			EndIf
		Next nX
		dbSelectArea(cAliasSB1)
		dbSkip()
	EndDo
	If lQuery
		dbSelectArea(cAliasSB1)
		dbCloseArea()
		dbSelectArea("SB1")
	EndIf
	#IFNDEF TOP
		dbSelectArea("SB6")
		RetIndex("SB6")
		Ferase(cIndSB6+OrdBagExt())
	#ENDIF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se os produtos devem ser aglutinados por NCM                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lNCM
		cAliasNCM := GetNextAlias()
		cArqNCM   := CriaTrab(aCampos,.T.)
		dbUseArea(.T.,__LocalDrive,cArqNCM,cAliasNCM,.F.,.F.)

		If lCodPro
			IndRegua(cAliasNCM,cArqNCM,"NCM+SITUACA+CNPJ+INSCR",,,Nil,.F.)	//?Por NCM
		Else
			IndRegua(cAliasNCM,cArqNCM,"CODIGO+SITUACA+CNPJ+INSCR",,,Nil,.F.)	//Por codigo produto
		EndIf

		dbSelectArea(aAlias[1])
		dbGotop()
		While !Eof()
			dbSelectArea(cAliasNCM)
			If MsSeek(Iif (lCodPro, (aAlias[1])->NCM, (aAlias[1])->CODIGO)+(aAlias[1])->SITUACA+(aAlias[1])->CNPJ+(aAlias[1])->INSCR)
				RecLock(cAliasNCM,.F.)
			Else
				RecLock(cAliasNCM,.T.)
			EndIf
			(cAliasNCM)->DESC_PRD	:=	(aAlias[1])->DESC_PRD
			(cAliasNCM)->CODIGO 	:= Iif (lCodPro, (aAlias[1])->NCM, (aAlias[1])->CODIGO)
			(cAliasNCM)->CODPRD 	:= (aAlias[1])->CODPRD
			(cAliasNCM)->UM     	:= (aAlias[1])->UM
			(cAliasNCM)->SITUACA	:= (aAlias[1])->SITUACA
			(cAliasNCM)->QUANT  	+= (aAlias[1])->QUANT
			(cAliasNCM)->CUSTO  	+= (aAlias[1])->CUSTO
			(cAliasNCM)->CNPJ   	:= (aAlias[1])->CNPJ
			(cAliasNCM)->INSCR  	:= (aAlias[1])->INSCR
			(cAliasNCM)->UF   		:= (aAlias[1])->UF
			(cAliasNCM)->NCM   		:= (aAlias[1])->NCM
			(cAliasNCM)->NOME   	:= (aAlias[1])->NOME
			(cAliasNCM)->CODNOME	:= (aAlias[1])->CODNOME
			(cAliasNCM)->BASEST 	+= (aAlias[1])->BASEST
			(cAliasNCM)->VALST		+= (aAlias[1])->VALST
			(cAliasNCM)->ALIQST		:= (aAlias[1])->ALIQST
			(cAliasNCM)->TIPO		:= (aAlias[1])->TIPO
			(cAliasNCM)->VALICMS	+= (aAlias[1])->VALICMS	//ICMS Operacoes Proprias
			(cAliasNCM)->ICMSRET	+= (aAlias[1])->ICMSRET	//ICMS ST
			If At((aAlias[1])->TIPO+"=",cCodInv) > 0
				(cAliasNCM)->CODINV := Substr(cCodInv,At((aAlias[1])->TIPO+"=",cCodInv)+3,1)
			Else
				(cAliasNCM)->CODINV := "1"	//Mercadorias
			Endif
			(cAliasNCM)->CLASSFIS	:= (aAlias[1])->CLASSFIS
			MsUnLock()
			dbSelectArea(aAlias[1])
			dbSkip()
		EndDo
		dbSelectArea(aAlias[1])
		dbCloseArea()
		dbSelectArea(cAliasNCM)
		dbCloseArea()
		FErase(cAliasNCM+OrdBagExt())
		FErase(aAlias[2]+GetDbExtension())
		aAlias[2] := cArqNCM
		dbUseArea(.T.,__LocalDrive,aAlias[2],aAlias[1],.F.,.F.)
	EndIf
	If l88STMG
		#IFNDEF TOP
			dbSelectArea("SD1")
			RetIndex("SD1")
			FErase(c88Ind+OrdBagExt())
		#ENDIF		
	Endif
Else
	dbSelectArea(aAlias[1])
	dbCloseArea()
	FErase(aAlias[2]+GetDbExtension())
	//dbSelectArea("SM0") daniel
EndIf
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FsQuery   ³ Autor ³ Eduardo Riera         ³ Data ³16/01/2003  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de selecao de registros atraves de comandos SQL      	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ExpA1: Array de controle                                    	³±±
±±³          ³       [1] Alias da tabela principal                          ³±±
±±³          ³       [2] Controle Interno ( ExpC )                          ³±±
±±³          ³       [3] Novo alias                                    (TOP)³±±
±±³          ³ExpN2: [1] Inicializacao                                    	³±±
±±³          ³       [2] Finalizacao                                        ³±±
±±³          ³ExpC3: Expressao SQL ( WHERE )                           (OPC)³±±
±±³          ³ExpC4: Expressao ADVPL ( Filter )                        (OPC)³±±
±±³          ³ExpC5: Expressao ADVPL ( Index  )                        (OPC)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA [1] Quantidade do Produto                              	³±±
±±³          ³     [2] Valor do Produto                                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FsQuery(aControle,nTipo,cWhere,cFilter,cKey, aIN, aJoin, cFields, cGroup, cFrom)

If Len(aControle)==2
	aadd(aControle,aControle[1])
EndIf
If nTipo == 1
	If aControle[1] <> aControle[3]
		ChkFile(aControle[1],.F.,aControle[3])
	EndIf
	dbSelectArea(aControle[3])
	aControle[2] := CriaTrab(,.F.)
	Do Case
	Case !Empty(cKey) .And. !Empty(cFilter)
		IndRegua(aControle[3],aControle[2],cKey,,cFilter,Nil,.F.)
	Case !Empty(cKey)
		IndRegua(aControle[3],aControle[2],cKey,,,Nil,.F.)
	EndCase
Else		
	If aControle[1] <> aControle[3]
		dbSelectArea(aControle[3])
		dbCloseArea()
		dbSelectArea(aControle[1])
	Else
		RetIndex(aControle[1])
	EndIf
	FErase(aControle[2]+OrdBagExt())
EndIf

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FsDump    ³ Autor ³ Eduardo Riera         ³ Data ³16/01/2003  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina generica de DUMP de arquivo                          	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ExpC1: Nome do arquivo de lay-out                           	³±±
±±³          ³ExpN2: [1] Para parametros                                  	³±±
±±³          ³       [2] Para impressao                                   	³±±
±±³          ³ExpC3: Nome do arquivo magnetico de destino                 	³±±
±±³          ³ExpC4: Diretorio de destino                                 	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      	³±±
±±³          ³                                                            	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FsDump(cLayOut,nTipo,cArquivo,cDir)

Local aArea   := GetArea()
Local Titulo  := "DUMP"
Local cDesc1  := "Este relatorio imprime a listagem de acompanhamento dos meios-magnetivos"
Local cDesc2  := ""
Local cDesc3  := ""
Local wnrel   := "DUMP"  // Nome do Arquivo utilizado no Spool
Local nomeprog:= "DUMP"  // nome do programa

Private Tamanho := "G" // P/M/G
Private Limite  := 220 // 80/132/220
Private lEnd    := .F.// Controle de cancelamento do relatorio
Private m_pag   := 1  // Contador de Paginas
Private nLastKey:= 0  // Controla o cancelamento da SetPrint e SetDefault
If nTipo == 1
	aReturn := { STR0005, 1,STR0006, 1, 2, 1, "",1 } //"Zebrado"###"Administracao"
	//[1] Reservado para Formulario
	//[2] Reservado para N§ de Vias
	//[3] Destinatario
	//[4] Formato => 1-Comprimido 2-Normal
	//[5] Midia   => 1-Disco 2-Impressora
	//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
	//[7] Expressao do Filtro
	//[8] Ordem a ser selecionada
	//[9]..[10]..[n] Campos a Processar (se houver)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Envia para a SetPrinter                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	wnrel:=SetPrint("",wnrel,"",@Titulo,cDesc1,cDesc2,cDesc3,.F.,,.T.,Tamanho,,.F.)
Else
	SetDefault(aReturn,"")
	RptStatus({|lEnd| FsImpDet(cLayOut,cArquivo,cDir,@lEnd,wnrel,nomeprog,Titulo)},Titulo)
EndIf
RestArea(aArea)
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FsImpDet  ³ Autor ³ Eduardo Riera         ³ Data ³16/01/2003  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina generica de DUMP de arquivo - Impressao              	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ExpL1: Controle de saida                                    	³±±
±±³          ³ExpC2: Nome do arquivo magnetico de destino                 	³±±
±±³          ³ExpC3: Diretorio de destino                                 	³±±
±±³          ³ExpC4: Nome do arquivo de impressao                         	³±±
±±³          ³ExpC5: Nome do programa de impressao                      	³±±
±±³          ³ExpC6: Titulo do relatorio                                	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      	³±±
±±³          ³                                                            	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FsImpDet(cLayOut,cFisico,cDir,lEnd,wnrel,nomeprog,Titulo)

Local aCabec   := {}
Local aDumpP   := {}
Local aDumpU   := {}
Local cLinha   := ""
Local cComando := ""
Local nX       := 0
Local nY       := 0
Local nZ       := 0
Local Li       := 100

Private cArquivo := cFisico //Utilizado dentro do layout do dump

If File(cLayOut)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o DUMP dos 30 primeiros e 30 ultimos registros                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cDir := AllTrim(cDir)
	FT_FUse(cDir+cArquivo)
	FT_FGotop()
	While ( !FT_FEof() )
		cLinha   := SubStr(FT_FREADLN(),1,220)
		If Len(aDumpP) < 30
			aadd(aDumpP,cLinha)
		EndIf
		aadd(aDumpU,cLinha)
		If Len(aDumpU) > 30
			aDumpU := aDel(aDumpU,1)
			aDumpU := aSize(aDumpU,30)
		EndIf
		FT_FSkip()
	EndDo
	FT_FUse()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime a listagem de acompanhamento                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Li > 60
		Li:=0
		@ 000,000 PSAY AvalImp(limite)
		For nY := 1 To Len(aCabec)
			@ Li,000 PSAY &(aCabec[nY])
			Li++
		Next nY
	EndIf
	FT_FUse(cLayOut)
	FT_FGotop()
	While ( !FT_FEof() )
		cLinha   := FT_FREADLN()
		nX       := At("]",cLinha)
		cComando := Upper(SubStr(cLinha,2,nX-2))
		Do Case
		Case cComando == "PSAY" .Or. cComando == "CABEC"
			If !Empty(SubStr(cLinha,nX+1))
				@ Li,000 PSAY &(SubStr(cLinha,nX+1))
			EndIf
			Li++
			If cComando == "CABEC"
				aadd(aCabec,SubStr(cLinha,nX+1))
			EndIf
		Case cComando == "DUMPP"
			For nY := 1 To Len(aDumpP)
				@ Li,000 PSAY aDumpP[nY]
				Li++
				If Li > 60
					Li:=0
					@ 000,000 PSAY AvalImp(limite)
					For nZ := 1 To Len(aCabec)
						@ Li,000 PSAY &(aCabec[nZ])
						Li++
					Next nZ
				EndIf
			Next nY
		Case cComando == "DUMPU"
			For nY := 1 To Len(aDumpU)
				@ Li,000 PSAY aDumpU[nY]
				Li++
				If Li > 60
					Li:=0
					@ 000,000 PSAY AvalImp(limite)
					For nZ := 1 To Len(aCabec)
						@ Li,000 PSAY &(aCabec[nZ])
						Li++
					Next nZ
				EndIf
			Next nY
		EndCase
		FT_FSkip()
	EndDo
	FT_FUSE()
	Set Device To Screen
	Set Printer To
	If ( aReturn[5] = 1 )
		dbCommitAll()
		OurSpool(wnrel)
	Endif
EndIf
MS_FLUSH()
Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³FisGetSer ³ Autor ³ Nereu Humberto Junior ³ Data ³27.02.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a serie valida para os validadores                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA:  ExpN[1] Serie valida                                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Serie a ser validada                                 ³±±
±±³          ³ExpC2: Tipo do Registro                                     ³±±
±±³          ³ExpC2: Especie - (Especifico para DES)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FisGetSer(cSerie,cTipo,cEspecie,cCFOP)

Local cRetorno := ""
DEFAULT cTipo  := ""
DEFAULT cEspecie := ""
DEFAULT cCFOP    := ""

If !Empty(cSerie)
	If Empty(cTipo)
		Do Case
		Case Substr(cSerie,1,1)=="B"
			cRetorno := "B  "
		Case Substr(cSerie,1,1)=="C"
			cRetorno := "C  "
		Case Substr(cSerie,1,1)=="E"
			cRetorno := "E  "
		Case Substr(cSerie,1,1)=="U"
			cRetorno := "1  "
		Case Substr(cSerie,1,1) $ "1234567890" .And. !Substr(cSerie,2,1) $ "1234567890 " .And. !Substr(cSerie,3,1) $ "1234567890 "
			cRetorno := "1  "
		Case Substr(cSerie,1,1) $ "1234567890 " .And. Substr(cSerie,2,1) $ "1234567890 " .And. Substr(cSerie,3,1) $ "1234567890 "
			cRetorno := cSerie
		OtherWise
			cRetorno := "1  "
		EndCase
		If !Empty(cEspecie)
			If AllTrim(cEspecie) == "NFS"
				If Substr(cSerie,1,1) $ "ACDE"
					cRetorno := Substr(cSerie,1,1)+Space(2)
				Endif
			Else
				cRetorno := cSerie
			Endif
		Endif
	ElseIf cTipo == "61"
		If !Substr(cSerie,1,1) $ "123456789U "
			cRetorno := "D  "
		Else
			cRetorno := "U  "
		Endif
	ElseIf cTipo == "70"
		If !Substr(cSerie,1,1) $ "123456789U "
			cRetorno := SubStr (cSerie, 1, 1)
		Else
			cRetorno := "U"
		Endif
	Endif
Else
	cRetorno := cSerie
Endif

Return(cRetorno)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³sfVldPReg ³ Autor ³ Gustavo G. Rueda      ³ Data ³26.06.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao utilizada para validar o (PREREG) dos INI's, podendo ³±±
±±º          ³inserir uma condicao ou uma funcao retornando uma string.   |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL: .T./.F.                                               ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array contendo todos PreReg                          ³±±
±±³          ³ExpN2: Controle                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function sfVldPReg (aPreReg, nHandle)
Local	lRet	:=	.T.
Local	nInd	:=	0
Local	aArea	:=	GetArea ()
Local	xVar
Local   cVar
//
If (Len (aPreReg)<>0)
	For nInd := 1 To Len (aPreReg)		
		cVar	:= aPreReg[nInd]
		xVar	:=	&(aPreReg[nInd])
		If (ValType(xVar)=="C") .And. !":="$cVar
			FWrite (nHandle, xVar+Chr(13)+Chr(10))
			lRet	:=	.T.
		Else
			If (ValType (xVar)=="L")
				If !xVar
					lRet	:=	xVar
					Exit
				EndIf
			Else
				lRet	:=	.T.
			EndIf
		EndIf
	Next nInd
EndIf
RestArea (aArea)
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ImpSpool  ³ Autor ³ Gustavo G. Rueda      ³ Data ³26.04.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao utilizada atraves dos ini's para impressao em spool  ³±±
±±º          ³de informacoes sob um layout basico.                        |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL: lRet - .T./.F.                                        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC: cNorma - Arquivo INI de configuracao.                 ³±±
±±³          ³ExpC: cDest - Nome do arquivo txt gerado                    ³±±
±±³          ³ExpC: cDir - Nome do diretorio onde o txt foi gerado.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³OBS       ³Para impressao deste relatório e necessario que as clausulas³±±
±±³          ³abaixo estejam configuradas conforme seguem:                ³±±
±±³          ³1 - Da mesma forma que o (PRE) deve ser criado uma clausula ³±±
±±³          ³chamada (IMP) onde devera conter um array com a primeira po-³±±
±±³          ³sicao indicando se o registro deve ser impresso (.T.) ou nao³±±
±±³          ³(.F.), caso esta clausula nao exista sera considerado .F. e ³±±
±±³          ³nenhum campo do registro sera impresso. A segunda e a ter-  ³±±
±±³          ³ceira posicao deste array definido pela clausula (IMP)      ³±±
±±³          ³he utilizada para indicar a coordenada do                   ³±±
±±³          ³campo chave de cada registro, onde a segunda posicao indica ³±±
±±³          ³a posicao inicial e a terceira posicao indica a qtd de len  ³±±
±±³          ³para este campo. A quarta posicao indica o nome do campo    ³±±
±±³          ³digitado no ini que indique o campo chave do registro. Ex:  ³±±
±±³          ³(IMP){.T.,1,2,"SEQ01"}                                      ³±±
±±³          ³2 - Quando um campo for impresso deve ter um label de 20 ca-|±±
±±³          ³racteres contando com as aspas logo apos a qtd de casas de- ³±±
±±³          ³cimais, em seguida deve se deixar um espaco em branco e in- ³±±
±±³          ³dicar novamente entre aspas com o tamanho de 20 caracteres  ³±±
±±³          ³a PICTURE a ser utilizada para a coluna em questao, em se-  ³±±
±±³          ³guida deve-se deixar outro espaco em branco e idicar o      ³±±
±±³          ³conteudo do campo, conforme atualmente utilizado. Ex:       ³±±
±±³          ³SEQ01      C 002 0 "TP             " "@!             " "TO" ³±±
±±³          ³3 - Para a impressao do relatorio, a qtd de len para uma    ³±±
±±³          ³coluna he a mesma definido no ini. No exemplo acima, o len  ³±±
±±³          ³da coluna para o campo SEQ01 he de 2 caracteres, portanto,  ³±±
±±³          ³o label da coluna deve respeitar esta regra.                ³±±
±±³          ³4 - Ao final do ini a ser utilizada esta funcao, deve-se    ³±±
±±³          ³inserir a seguinte chamada de funcao. Ex:                   ³±±
±±³          ³ImpSpool (MV_PAR03, MV_PAR04, MV_PAR05), onde:              ³±±
±±³          ³MV_PAR03 = Arquivo ini de configuracao.                     ³±±
±±³          ³MV_PAR04 = Arquivo txt gerado atraves do ini.               ³±±
±±³          ³MV_PAR05 = Diretorio destino do arquivo txt gerado.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ImpSpool (cNorma, cDest, cDir, aArqSpool)
Local 		aArea		:=	GetArea ()
Local		lRet		:=	.T.
Local 		cTitulo  	:= 	STR0010
Local 		cDesc1  	:= 	STR0009
Local 		cDesc2  	:= 	""
Local 		cDesc3  	:= 	""
Local 		wnrel   	:= 	"Mata950"
Local 		NomeProg	:= 	"Mata950"
Private 	Tamanho 	:= 	"G" 	// P/M/G
Private 	Limite  	:= 	220 	// 80/132/220
Private 	lEnd    	:= 	.F.		// Controle de cancelamento do relatorio
Private 	m_pag   	:= 	1  		// Contador de Paginas
Private		nLastKey	:= 	0  		// Controla o cancelamento da SetPrint e SetDefault
Private 	aReturn 	:= { STR0010, 1,STR0011, 1, 2, 1, "",1 } //"Zebrado"###"Administracao"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Envia para a SetPrinter                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel	:=	SetPrint ("", NomeProg, "", @cTitulo, cDesc1, cDesc2, cDesc3, .F.,, .F., Tamanho,, .F.)
//
If (nLastKey==27)
	Return (lRet)
Endif
//
SetDefault (aReturn, "")
//
If (nLastKey==27)
	Return (lRet)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preparacao do inicio de processamento do arquivo pre-formatado          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus ({|lEnd| GeraSpool (cNorma, cDest, cDir, aArqSpool)}, cTitulo)
//
If (aReturn[5]==1)
	Set Printer To
	ourspool(wnrel)
Endif
MS_FLUSH()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura area ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea (aArea)
Return (lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GeraSpool ³ Autor ³ Gustavo G. Rueda      ³ Data ³26.04.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de impressao.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL: lRet - .T./.F.                                        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC: cNorma - Arquivo INI de configuracao.                 ³±±
±±³          ³ExpC: cDest - Nome do arquivo txt gerado                    ³±±
±±³          ³ExpC: cDir - Nome do diretorio onde o txt foi gerado.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraSpool (cNorma, cDest, cDir, aArqSpool)
Local	lRet		:=	.T.
Local	nTamNorma	:=	0
Local	nTamTxt		:=	0
Local	nReadNorma	:=	0
Local	nReadTxt	:=	0
Local	nHandleNorma:=	0
Local	nHandleTxt	:=	0
Local	nByteNorma	:=	1
Local	nByteTxt	:=	1
Local	cTitulo		:=	""
Local	lFirst		:=	.T.
Local	aColImp		:=	{}
Local	aImprime	:=	{.F.,,,,.F.}	//1-Indica se imprime (.T. ou .F.), 2-Posicao inicial chave registro, 3-Len do indentificador, 4-Nome do campo na estrutura do ini, 5-Analitico(.f.) ou Sintetico (.t.)
Local	aLidosNorma	:=	{}
Local	aLidosTxt	:=	{}
Local	cLinhaNorma	:=	""
Local	cLinhaTxt	:=	""
Local	cLinha		:=	""
Local	cLinha2		:=	""
Local	cChaveNorma	:=	""
Local	cChaveTxt	:=	""
Local	nInd		:=	1
Local	aColuna		:=	{}
Local	nLin		:=	99
Local	nTipo		:=	18
Local	nPosInicial	:=	1
Local	nIniCampo	:=	0
Local	nLenCampo	:=	0
Local	cDetCampo	:=	""
Local	aDetImp		:=	{}
Local	cTipoCampo	:=	""
Local	cMaskCampo	:=	""
Local	cFundo		:=	""
Local	cDivisao	:=	""
Local	lNumber		:=	.T.
Local	lGerou		:=	.T.
Local	cBarra		:=	""
Local	nLinPag		:=	60
Local	lLinha		:=	.T.
Local	cLegenda	:=	""
Local	cDecimal	:=	""
Local	aCampos		:=	{}
Local	nPosCampos	:=	0
Local	aArqSpoolX	:=	aArqSpool
Local	nI			:=	0
Local	lLoop		:=	.F.
Local	lVariosArq	:=	Len (aArqSpoolX)>0
Local	cDelimitador:=	""
Local	nCmpDel		:=	0
Local	lSintetico	:=	aImprime[5]
Local	nLenCmp		:=	0
Local	cArqBloco	:=	""	//Nome do arquivo para controle, pois com este nome me certifico de que o arquivo TXT
//  gerado aberto no momento se refere a IN ou a um bloco dela (no caso de varios arquivos. Ex: NORMA086/SINCONF)
//
If (File(cNorma)) .And. ((File(cDir+cDest)) .Or. lVariosArq)
	nHandleNorma	:=	FOpen (cNorma)
	nTamNorma		:=	FSeek (nHandleNorma, 0, 2)
	FSeek (nHandleNorma, 0, 0)
	nReadNorma 	:= 	FRead (nHandleNorma, @cLinha, nTamNorma)
	//
	lVariosArq	:=	Len(aArqSpoolX)>1
	If !lVariosArq
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento para quando existir somente uma clausula ARQ para ³
		//³  todo o arquivo.                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDest	:=	Iif( Len(aArqSpoolX)==1,aArqSpoolX[1],cDest)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento para quando for uma IN para um arquivo TXT gerado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		cArqBloco	:=	cDest
		aAdd (aArqSpoolX, cDest)
	EndIf
	//
	For nI := 1 To Len (aArqSpoolX)
		FT_FUse(cDir+aArqSpoolX[nI])
		FT_FGotop()
		//
		While nByteNorma<=nTamNorma .And. ( !FT_FEof() )
			aLidosNorma	:=	LerLinha (cLinha, nByteNorma)	//Funcao utilizada para ler registro a registro do txt gerado.
			cLinhaNorma	:=	SubStr (aLidosNorma[1], 1, At (Chr (13)+Chr(10), aLidosNorma[1])-1)
			nByteNorma	:=	aLidosNorma[2]
			//
			If (lVariosArq)	//Somente Para inis que utilizam a clausula (ARQ)
				If (AllTrim (SubStr (cLinhaNorma, 1, 1))$"[{")
					lLoop	:=	.F.
				EndIf
				//
				If (lLoop)
					Loop
				EndIf
			EndIf
			//
			Do Case
			Case (AllTrim (SubStr (cLinhaNorma, 1, 1))$"[{") .Or. nByteNorma>nTamNorma
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Impressao efetuada a cada bloco ou quando o proximo while for falso.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (aImprime[1]) .And. !(lFirst) .And. (aArqSpoolX[nI]$cArqBloco)
					cFundo		:=	""
					cDivisao	:=	""
					cBarra		:=	""
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste for monta-se o nome das colunas e o fundo para ser utilizado pela funcao FMTLIN³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nInd := 1 To Len (aColImp)
						aAdd (aColuna, AllTrim (SubStr (aColImp[nInd][7], 1, aColImp[nInd][4])))
						//
						cFundo		+=	"|"+Replicate ("#", aColImp[nInd][4])
						cDivisao	+=	"+"+Replicate ("-", aColImp[nInd][4])
					Next nInd
					cFundo		+=	"|"
					cDivisao	+=	"+"
					cBarra		:=	Replicate ("-", Len (cFundo))
					//
					While ( !FT_FEof() )
						//
						lGerou	:=	.F.
						lNumber	:=	.F.
						If ValType (cChaveNorma)=="N"
							lNumber		:=	.T.
							cChaveNorma	:=	StrZero (cChaveNorma, Len (AllTrim (cChaveTxt)))
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Padronizo a comparacao, pois pode ocorrer de em algum registro o len do campo chave for diferente de um outro registro.  ³
						//³Ex: Por default, na maioria dos registros os campos chaves possuem 2 caracteres mais em um registro em especifico,       ³
						//³o campo chave he formado por 3 caracteres, portanto na proxima passagem por esta linha, quando a qtd de caracteres for 2,³
						//³tera de ser transformada para 2 caracteres antes da comparacao. O exemplo he de 2, mas pode ser a qualquer qtd.          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If  cChaveNorma==Left (cChaveTxt, Len (AllTrim (cChaveNorma)))
							cChaveTxt	:=	Left (cChaveTxt, Len (AllTrim (cChaveNorma)))
						EndIf
						//
						If cChaveNorma<>cChaveTxt
							cLinhaTxt	:=	FT_FReadLn()

							If (lVariosArq)	//Se o ini gerar mais de um arquivo aceito todos os registros contidos no arquivo como o mesmo bloco.
								cChaveTxt	:=	cChaveNorma		//Somente Para inis que utilizam a clausula (ARQ)
							Else
								cChaveTxt	:=	SubStr (cLinhaTxt, aImprime[2], aImprime[3])
							EndIf
							//
							If lNumber
								cChaveNorma	:=	StrZero (Val (cChaveNorma), Len (AllTrim (cChaveTxt)))
							EndIf
						EndIf
						//
						If (cChaveNorma==cChaveTxt)
							lGerou	:=	.T.
							//
							If nLin>=nLinPag
								nLin	:=	cabec (STR0008, "", "", "MATA950", "G", nTipo)
							EndIf
							//
							nLin++
							FmtLin ({cTitulo}, STR0007,,"@X", @nLin)
							FmtLin ({}, cBarra,,, @nLin)
							FmtLin (aColuna, cFundo,,"@X", @nLin)
							FmtLin ({}, cDivisao,,, @nLin)
							//
							lLinha	:=	.F.
							//
							While ( !FT_FEof() ) .And. ( cChaveNorma == cChaveTxt )
								//Soh zero quando for analitico pois nao precisarah acumular (no caso do sintetico)
								If !lSintetico
									aDetImp	:=	{}
								EndIf
								//
								If nLin>=nLinPag
									If (lLinha)
										lLinha	:=	.F.
										FmtLin ({}, cBarra,,, @nLin)
									EndIf
									FmtLin ({}, STR0013,,, @nLin)
									nLin	:=	cabec (STR0008, "", "", "MATA950", "G", nTipo)
									nLin++
									FmtLin ({cTitulo}, STR0007,,"@X", @nLin)
									FmtLin ({}, cBarra,,, @nLin)
								EndIf
								//
								For nInd := 1 To Len (aColImp)
									cTipoCampo	:=	aColImp[nInd][2]
									nIniCampo	:=	aColImp[nInd][3]
									nLenCampo	:=	aColImp[nInd][4]
									nDecimal	:=	aColImp[nInd][5]
									//Quando for analitico gero linha a linha do arquivo texto
									If !lSintetico
										If Empty (cDelimitador)
											If ("N"$cTipoCampo)
												If (nDecimal<>0)
													cMaskCampo	:=	A950Tm (Val (SubStr (cLinhaTxt, nIniCampo, nLenCampo)), nLenCampo, nDecimal)
													cDetCampo	:=	IntToDec (SubStr (cLinhaTxt, nIniCampo, nLenCampo), cMaskCampo, nDecimal)
												Else
													cDetCampo	:=	SubStr (cLinhaTxt, nIniCampo, nLenCampo)
												EndIf
											ElseIf ("C"$cTipoCampo)
												cMaskCampo	:=	A950Tm (SubStr (cLinhaTxt, nIniCampo, nLenCampo), nLenCampo, nDecimal)
												cDetCampo	:=	Transform (SubStr (cLinhaTxt, nIniCampo, nLenCampo), cMaskCampo)
											ElseIf ("D"$cTipoCampo)
												cDetCampo	:=	StrZero (Day(StoD (SubStr (cLinhaTxt, nIniCampo, nLenCampo))),2)+"/"+StrZero (Month(StoD (SubStr (cLinhaTxt, nIniCampo, nLenCampo))),2)+"/"+Right (StrZero (Year(StoD (SubStr (cLinhaTxt, nIniCampo, nLenCampo))),4), 2)
											EndIf
										Else
											nCmpDel	:=	aColImp[nInd][8]
											cDetCampo	:=	RetCmpDel (cLinhaTxt, cDelimitador, nCmpDel)
										EndIf
										//
										aAdd (aDetImp, cDetCampo)

										//Se for sintetico soh gero o totalizador
									Else
										cDetCampo	:=	Space (nLenCampo)
										//Monto o totalizador somente para campos numericos
										If ("N"$cTipoCampo)
											//Este 6 define que somente irei pegar campo que armazenarah valor a ser
											//	totalizado. Ex: Aliquota possui no maximo 6 (999.99)
											If (nDecimal<>0) .And. (nLenCampo>6)
												cMaskCampo	:=	A950Tm (Val (SubStr (cLinhaTxt, nIniCampo, nLenCampo)), nLenCampo, nDecimal)
												cDetCampo	:=	SubStr (cLinhaTxt, nIniCampo, nLenCampo)
												//
												If (Len (aDetImp)<Len (aColImp))//Para a primeira linha do txt inicializo o array com um add, nas proximas vou acumulando
													aAdd (aDetImp, {Val (cDetCampo), cMaskCampo, nDecimal})
												Else
													aDetImp[nInd][1]	+=	Val (cDetCampo)
												EndIf
											EndIf
										EndIf
										//
										//Este add somente serah executado para a primeira linha quando o conteudo da
										//	variavel cDetCampo estiver em branco.
										If Empty (cDetCampo) .And. (Len (aDetImp)<Len (aColImp))
											aAdd (aDetImp, {cDetCampo, "", 0})
										EndIf
									EndIf
								Next nInd
								//
								//Somente gero linha a linha quando for analitico
								If !lSintetico
									FmtLin (aDetImp, cFundo,,, @nLin)
								EndIf
								lLinha	:=	.T.
								//
								FT_FSkip()
								cLinhaTxt := FT_FReadLn()
								//
								If (lVariosArq)	//Se o ini gerar mais de um arquivo aceito todos os registros contidos no arquivo como o mesmo bloco.
									cChaveTxt	:=	cChaveNorma		//Somente Para inis que utilizam a clausula (ARQ)
								Else
									cChaveTxt	:=	SubStr (cLinhaTxt, aImprime[2], aImprime[3])
								EndIf
							EndDo
							//
							If (cChaveNorma<>cChaveTxt)
								Exit
							EndIf
						Else
							FT_FSkip()
							cLinhaTxt := FT_FReadLn()
							//
							If (lVariosArq)	//Se o ini gerar mais de um arquivo aceito todos os registros contidos no arquivo como o mesmo bloco.
								cChaveTxt	:=	cChaveNorma		//Somente Para inis que utilizam a clausula (ARQ)
							Else
								cChaveTxt	:=	SubStr (cLinhaTxt, aImprime[2], aImprime[3])
							EndIf
						EndIf
					EndDo
					//
					If (lGerou)
						//
						//Somente gero quando for sintetico pois trata-se do totalizador de cada registro
						If lSintetico
							For nInd := 1 To Len (aDetImp)
								cDetCampo	:=	aDetImp[nInd][1]
								If !Empty (cDetCampo)
									cDetCampo	:=	IntToDec (aDetImp[nInd][1], aDetImp[nInd][2], aDetImp[nInd][3])
								EndIf
								aDetImp[nInd]	:=	cDetCampo
							Next nInd
							FmtLin (aDetImp, cFundo,,, @nLin)
						EndIf
						FmtLin ({}, cBarra,,, @nLin)
						If !Empty (cLegenda)
							FmtLin ({cLegenda}, STR0014,,"@X", @nLin)
							cLegenda	:=	""
						EndIf
					Else
						FT_FGotop()
					EndIf
				EndIf
				//
				cTitulo		:=	AllTrim (SubStr (cLinhaNorma, 5, At ("]", cLinhaNorma)-5))
				lFirst		:=	.F.
				aImprime	:=	{.F.,,,,.F.}
				aColImp		:=	{}
				aColuna		:=	{}
				nPosInicial	:=	1
				cChaveNorma	:=	""
				aCampos		:=	{}
				cDelimitador:= 	""
				nCmpDel		:=	0
				aDetImp		:=	{}
				//
				If (lVariosArq)	//Somente para ini com clausula (ARQ)
					cChaveTxt	:=	""
				EndIf
				//
			Case "(DEL)"$AllTrim (SubStr (cLinhaNorma, 1, 5))
				cDelimitador:=	SubStr (AllTrim (SubStr (cLinhaNorma, 6)), 1, 1)

			Case "(ARQ)"$AllTrim (SubStr (cLinhaNorma, 1, 5))
				cArqBloco	:=	AllTrim (SubStr (cLinhaNorma, 6))
				If ("&"$cArqBloco)
					cArqBloco	:=	&(AllTrim(SubStr (cArqBloco, At ("&", cArqBloco)+1)))
				EndIf
				If !(aArqSpoolX[nI]$cArqBloco)
					lLoop	:=	.T.
				EndIf

			Case "(IMP)"$AllTrim (SubStr (cLinhaNorma, 1, 5))
				aImprime	:=	&(AllTrim (SubStr (cLinhaNorma, 6)))
				lSintetico 	:= 	Iif (Len (aImprime)<>5, .F., &(aImprime[5]))

			Case "(LEG)"$AllTrim (SubStr (cLinhaNorma, 1, 5))
				cLegenda	:=	&(AllTrim (SubStr (cLinhaNorma, 6)))

			Case "(CMP)"$AllTrim (SubStr (cLinhaNorma, 1, 5))
				aCampos	:=	&(AllTrim (SubStr (cLinhaNorma, 6)))

			Case !(AllTrim (SubStr (cLinhaNorma, 1, 1))$"(") .And. (aImprime[1])
				//
				nCmpDel++
				nPosCampos	:=	aScan (aCampos, {|aX| aX[1]==AllTrim (SubStr (cLinhaNorma, 01, 10))})
				//
				If nPosCampos<>0
					nLenCmp	:=	Iif (Len (aCampos[nPosCampos])==3, aCampos[nPosCampos][3], Val(SubStr (cLinhaNorma, 14, 3)))
					aAdd (aColImp, {AllTrim (SubStr (cLinhaNorma, 01, 10)), SubStr (cLinhaNorma, 12, 01), nPosInicial, nLenCmp, Val (SubStr (cLinhaNorma, 18, 01)), SubStr (cLinhaNorma, 20), Iif (Empty (aCampos[nPosCampos][2]), aCampos[nPosCampos][1], aCampos[nPosCampos][2]), nCmpDel})
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Este if trata o codigo de identificacao de cada registro como fixo no proprio ini para³
				//³posterior associacao com o txt gerado.                                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aImprime[1] .And. (AllTrim (SubStr (cLinhaNorma, 01, 10))$aImprime[4]) .And. !(lVariosArq)
					cChaveNorma	:=	&(AllTrim (SubStr (cLinhaNorma, 20)))

				ElseIf (lVariosArq)	//Somente Para inis que utilizam a clausula (ARQ)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se o ini gerar varios arquivos como por exemplo a NORMA086, essume-se que cada arquivo identifica um registro  e o codigo³
					//³de identificacao de cada registro e assumido como ALL.                                                                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cChaveNorma	:=	"ALL"
				EndIf
				//
				nPosInicial	+=	Val(SubStr (cLinhaNorma, 14, 3))
			EndCase
			//
		EndDo
		//
		FT_FUse()
	Next nI
	//
	FClose (nHandleNorma)
	FT_FUse()
EndIf
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³LerLinha  ³ Autor ³ Gustavo G. Rueda      ³ Data ³28.04.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao utilizada para ler linha-a-linha de um arquivo texto.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA[1]: String lida                                        ³±±
±±³          ³ExpA[2]: Bytes lidos                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC: cLinha - Buffer do arquivo a ser processado           ³±±
±±³          ³ExpN: nInicio - Byte inicial para leitura                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MATA950        |                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LerLinha (cLinha, nInicio)
Local 	cString 	:= 	""
Local	nLidos 		:=	nInicio
//
While .T.
	cChar 		:= 	SubStr (cLinha, nLidos, 1)
	cString		+=	cChar
	nLidos++
	//
	If cChar==chr (10)
		cString := cString
		Exit
	EndIf
EndDo
Return {cString, nLidos}
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³A950Tm    ³ Autor ³ Gustavo G. Rueda      ³ Data ³28.04.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao utilizada para retornar a Picture para um numero ou  ³±±
±±³          ³caracter.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC: cRetPic - Picture formada no processamento. No caso   ³±±
±±³          ³de Numero sera retornado @E.... e no caso de caracter @!.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpU: uCampo - Conteudo de um campo a ser processado        ³±±
±±³          ³ExpN: nLen - Numero de bytes para formatar a picture        ³±±
±±³          ³ExpN: nDec - Numero de bytes para a casa decimal            ³±±
±±³          ³ExpN: lEstrang - Nao considera nenhuma picture para casos   ³±±
±±³          ³estrangeiros.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MATA950        |                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A950Tm (uCampo, nLen, nDec, lEstrang)
Local	cPic		:=	""
Local	cRetPic		:=	""
Local	nInicio		:=	0
//
lEstrang := Iif (lEstrang==Nil, .F., lEstrang)
//
If nDec==NIL
	nDec	:=	GetMv("mv_cent")
EndIf
//
If Valtype (uCampo)=="N"
	cPic := Iif (GetMv("mv_milhar"), "999,999,999,999,999,999,999,999", "9999999999999999999999999999999")+Iif (nDec>0, ("."+Replicate ("9", nDec)),"")
ElseIf Valtype (uCampo)=="C"
	cRetPic := "@!"
EndIf
//
nInicio	:=	Len (cPic)-nLen
nInicio++
//
While (nInicio<=Len (cPic)) .And. Valtype (uCampo)=="N"
	If !(nInicio==Len (cPic)-nLen .And. SubStr (cPic, nInicio, 1)$".,")
		cRetPic	+=		SubStr (cPic, nInicio, 1)
	EndIf
	//
	nInicio++
End
//
If !(lEstrang) .And. !"@!"$cRetPic
	cRetPic	:=	"@E "+cRetPic
EndIf
Return (cRetPic)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³IntToDec  ³ Autor ³Gustavo G. Rueda       ³ Data ³28.04.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para conversao dos valores gravados nos arquivos     ³±±
±±³          ³ textos conforme instrucao normativa. Especificamente para  ³±±
±±³          ³ numeros decimais.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN -> nDec - numero convertido.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC -> cInt - Numerono formato de caracter a ser convertido³±±
±±³          ³ExpC -> cMask - Mascara a ser utilizada apos conversao.     ³±±
±±³          ³ExpN -> nDec - Qtd de casas decimais.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MATA950        |                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IntToDec (cInt, cMask, nDec)
Local		cDec	:=	""
//
nDec := Iif (nDec==Nil, 2, nDec)
If (ValType (cInt)$"N")
	cInt	:=	Str (cInt)
EndIf
//
cDec	:=	Transform (Val (Left (AllTrim (cInt), Len (AllTrim (cInt))-nDec)+"."+Right (AllTrim (cInt), nDec)), cMask)
Return (cDec)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetTotICMSºAutor  ³Sergio S. Fuzinaka  º Data ³ 05/09/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Retorna o Total de ICMS Proprio e ST do Produto sujeito a STº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MATA950	                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RetTotICMS(cProduto,dUltFec,nSaldo,c88Ind,aNFsProc,lRgEspSt,lUsaSFT)

Local aArea		:= GetArea()
Local nRecno	:= 0
Local aRet		:= {0,0}
Local cAliasSD1	:= "SD1"
Local nQuant	:= 0
Local bCond		:= {||}
Local nVlrUnit	:= 0	//Valor Unitario do ICMS PROPRIO
Local nVlrUnST	:= 0	//Valor Unitario do ICMS ST
Local nSldDif	:= 0	//Diferenca de Saldo
Local nValIcms	:= 0	//ICMS PROPRIO Proporcional
Local nIcmsRet	:= 0	//ICMS ST Proporcional
Local nRetInd	:= 0
Local aDtFec	:= {}	//Datas de Fechamento do Produto
Local nX		:=	0
Local cChave	:= ""
Local lMonta88	:= .T. 

#IFDEF TOP
	Local aStruSD1 	:= 	{}
	Local cQuery   	:=	""
	Local nY		:= 0
#ELSE
	Local cInd		:=	""
	Local cFiltro	:=	""
#ENDIF

Default aNFsProc 	:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array contendo as datas de fechamento do produto ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB9")
dbSetOrder(1)
If dbSeek(xFilial("SB9")+cProduto)
	While !Eof() .And. xFilial("SB9") == SB9->B9_FILIAL .And. cProduto == SB9->B9_COD
		If Ascan(aDtFec,{|x| x[1]==SB9->B9_DATA}) == 0
			AADD(aDtFec,{SB9->B9_DATA})
		Endif
		dbSkip()
	Enddo
	AADD(aDtFec,{CtoD("")})
	aSort(aDtFec,,,{|x,y| x[1]>y[1]}) 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ As ultimas Notas Fiscais de Compra do Produto    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SD1")
	dbSetOrder(6)

	For nX := 1 To Len(aDtFec)
		If nX > 1
			#IFDEF TOP
				dbSelectArea(cAliasSD1)
				dbCloseArea()
			#ELSE
				dbSelectArea(cAliasSD1)
				RetIndex(cAliasSd1)
				FErase(cInd+OrdBagExt())
			#ENDIF
		Endif		
		#IFDEF TOP
			cAliasSD1 := "AliasSD1"
			aStruSD1  := SD1->(dbStruct())
			cQuery    := "SELECT D1_FILIAL,D1_TIPO,D1_DTDIGIT,D1_VALICM,D1_QUANT,D1_ICMSRET,D1_BRICMS,D1_DOC,D1_SERIE,D1_ITEM,D1_FORNECE,D1_LOJA,D1_COD "
			cQuery    += "FROM " + RetSqlName("SD1") + " "
			cQuery    += "WHERE D1_FILIAL = '" + xFilial("SD1") + "' AND "
			cQuery    += "D1_COD = '" + cProduto + "' AND "
			cQuery    += "D1_TIPO NOT IN('P','I','C') AND "	
			cQuery    += "D1_DTDIGIT < '" + Dtos(dUltFec) + "' AND "
			cQuery    += "D1_DTDIGIT >= '" + Dtos(aDtFec[nX][1]) + "' AND "			
			If !lRgEspSt
				cQuery	+= "D1_BRICMS > 0 AND "
			Endif
			cQuery    += "D_E_L_E_T_= ' ' "
			cQuery    += "ORDER BY D1_DTDIGIT DESC"
			cQuery    := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD1,.T.,.T.)
			For nY := 1 To Len(aStruSD1)
				If ( aStruSD1[nY][2] <> "C" )
					TcSetField(cAliasSD1,aStruSD1[nY][1],aStruSD1[nY][2],aStruSD1[nY][3],aStruSD1[nY][4])
				EndIf
			Next nY
		#ELSE
			cInd	:=	CriaTrab(NIL,.F.)
			cFiltro	:=	"D1_FILIAL == '" + xFilial("SD1") + "'"
			If !lRgEspSt
				cFiltro	+=	" .And. !(D1_TIPO $ 'P/I/C') .And. D1_BRICMS > 0 .And. D1_COD == '" + cProduto + "' .And. Dtos(D1_DTDIGIT) < '" + Dtos(dUltFec) + "'.And. Dtos(D1_DTDIGIT) >= '" + Dtos(aDtFec[nX][1]) + "'"
			Else
				cFiltro	+=	" .And. !(D1_TIPO $ 'P/I/C') .And. D1_COD == '" + cProduto + "' .And. Dtos(D1_DTDIGIT) < '" + Dtos(dUltFec) + "'.And. Dtos(D1_DTDIGIT) >= '" + Dtos(aDtFec[nX][1]) + "'"
			Endif
			IndRegua (cAliasSD1,cInd,IndexKey(),,cFiltro,Nil,.F.)
			dbClearIndex()	
			nRetInd := RetIndex(cAliasSD1)
			dbSetIndex(c88Ind+OrdBagExt())  
			dbSetIndex(cInd+OrdBagExt())
			dbSetOrder(nRetInd+2)
			dbGoTop()			
		#ENDIF

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se possuir regime especial de ST, ira verificar se o TES utilizado³
		//³e para movimentos de Regime Especial.                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lMonta88 	:= .T.
		nQuant 		:= 0
		If lRgEspSt
			lMonta88 := RetMonta88((cAliasSD1)->D1_BRICMS,(cAliasSD1)->D1_SERIE,;
						(cAliasSD1)->D1_DOC,(cAliasSD1)->D1_FORNECE,(cAliasSD1)->D1_LOJA,;
						(cAliasSD1)->D1_ITEM,(cAliasSD1)->D1_COD,lUsaSFT)
		Endif
		
		If lMonta88
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Armazena o item da nota fiscal que foi processado para composicao do estoque de ST³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cChave := (cAliasSD1)->D1_FILIAL+(cAliasSD1)->D1_DOC+(cAliasSD1)->D1_SERIE+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA+(cAliasSD1)->D1_COD+(cAliasSD1)->D1_ITEM
			If aScan(aNFsProc,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7]==cChave}) == 0
				Aadd(aNFsProc,{(cAliasSD1)->D1_FILIAL,(cAliasSD1)->D1_DOC,(cAliasSD1)->D1_SERIE,(cAliasSD1)->D1_FORNECE,(cAliasSD1)->D1_LOJA,(cAliasSD1)->D1_COD,(cAliasSD1)->D1_ITEM})
			Endif

			dbEval({|| nQuant += D1_QUANT})
		Endif
		
		If nQuant >= nSaldo
			Exit
		Endif
	Next nX

	dbSelectArea(cAliasSD1)
	#IFDEF TOP
		bCond := {|| !Eof()}
		dbGoTop()
	#ELSE
		bCond := {|| !Bof()}	
		dbGoBottom()	
	#ENDIF
	nQuant := 0
	While Eval(bCond) .And. (nQuant < nSaldo)
		
		nValIcms	:= (cAliasSD1)->D1_VALICM	//ICMS PROPRIO
		nIcmsRet	:= (cAliasSD1)->D1_ICMSRET	//ICMS ST
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se possuir regime especial de ST, ira verificar se o TES utilizado³
		//³e para movimentos de Regime Especial.                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lMonta88 	:= .T.
		If lRgEspSt
			lMonta88 := RetMonta88((cAliasSD1)->D1_BRICMS,(cAliasSD1)->D1_SERIE,;
						(cAliasSD1)->D1_DOC,(cAliasSD1)->D1_FORNECE,(cAliasSD1)->D1_LOJA,;
						(cAliasSD1)->D1_ITEM,(cAliasSD1)->D1_COD,lUsaSFT)
		Endif
	
		If lMonta88        

		    If (cAliasSD1)->D1_TIPO == "N"
				nRecno := Recno()
			    NfCompl(cAliasSD1,@nValIcms,@nIcmsRet,dUltFec,nRetInd,@aNFsProc,lUsaSFT,lRgEspSt)
				dbSelectArea(cAliasSD1)
				#IFNDEF TOP
					dbSetOrder(nRetInd+2)
				#ENDIF
		   		dbGoTo(nRecno)
		    Endif
		
			If (nQuant + (cAliasSD1)->D1_QUANT) > nSaldo
				nVlrUnit	:= (nValIcms / (cAliasSD1)->D1_QUANT)	//Valor Unitario do ICMS PROPRIO
				nVlrUnST	:= (nIcmsRet / (cAliasSD1)->D1_QUANT)	//Valor Unitario do ICMS ST
				nSldDif		:= (nSaldo - nQuant)		//Diferencao de Saldo
				nValIcms	:= (nVlrUnit * nSldDif)		//ICMS PROPRIO Proporcional
				nIcmsRet	:= (nVlrUnST * nSldDif)		//ICMS ST Proporcional
			Endif
			
			nQuant	+= (cAliasSD1)->D1_QUANT
			aRet[1]	+= nValIcms		//ICMS Proprio
			aRet[2]	+= nIcmsRet		//ICMS ST
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Armazena o item da nota fiscal que foi processado para composicao do estoque de ST³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cChave := (cAliasSD1)->D1_FILIAL+(cAliasSD1)->D1_DOC+(cAliasSD1)->D1_SERIE+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA+(cAliasSD1)->D1_COD+(cAliasSD1)->D1_ITEM
			If aScan(aNFsProc,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7]==cChave}) == 0
				Aadd(aNFsProc,{(cAliasSD1)->D1_FILIAL,(cAliasSD1)->D1_DOC,(cAliasSD1)->D1_SERIE,(cAliasSD1)->D1_FORNECE,(cAliasSD1)->D1_LOJA,(cAliasSD1)->D1_COD,(cAliasSD1)->D1_ITEM})
			Endif
		Endif

		#IFDEF TOP
			dbSkip()
		#ELSE
			dbSkip(-1)
		#ENDIF
	Enddo
	
	#IFDEF TOP
		dbSelectArea(cAliasSD1)
		dbCloseArea()
	#ELSE
		dbSelectArea(cAliasSD1)
		RetIndex(cAliasSd1)
		FErase(cInd+OrdBagExt())
	#ENDIF

Endif

RestArea(aArea)

Return(aRet)

Static Function RetMonta88(nBrICMS,cSerie,cNF,cFornece,cLoja,cItem,cCod,lUsaSFT)

Local lMonta88	:= .F.

If lUsaSFT 
	SFT->(dbSetOrder(1))
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O registro devera ser gerado:                                     ³
//³- quando na NF existir ICMS Retido                                ³
//³- quando na NF existir a indicacao de que a operacao faz parte do ³
//³  Regime Especial de ST, onde, mesmo sem ST, o item devera ser    ³
//³  apresentado nos registros 88.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nBrICMS == 0
	If lUsaSFT
		If SFT->(dbSeek(xFilial("SFT")+"E"+cSerie+cNF+cFornece+cLoja+cItem+cCod))
			If SFT->FT_RGESPST == "1"
				lMonta88 := .T.
			Endif
		Endif	
	Endif
Else 
	lMonta88 := .T.
Endif     

Return lMonta88

Static Function NfCompl(cAliasSD1,nValIcms,nIcmsRet,dUltFec,nRetInd,aNFsProc,lUsaSFT,lRgEspSt)

Local cAlias	:= "SD1"
Local cDoc		:= (cAliasSD1)->D1_DOC
Local cSerie	:= (cAliasSD1)->D1_SERIE
Local cItem		:= (cAliasSD1)->D1_ITEM
Local cChave	:= ""
Local lMonta88	:= .T.

#IFDEF TOP
	Local aStru 	:=	{}
	Local cQuery   	:=	""
	Local nX		:=	0                           
#ENDIF

Default aNFsProc := {}

#IFDEF TOP
	cAlias	:= "ComplSD1"
	aStru	:= SD1->(dbStruct())
	cQuery	:= "SELECT D1_NFORI,D1_SERIORI,D1_ITEMORI,D1_VALICM,D1_ICMSRET,D1_BRICMS,"
	cQuery	+= "D1_FILIAL,D1_DOC,D1_SERIE,D1_FORNECE,D1_LOJA,D1_COD,D1_ITEM "
	cQuery	+= "FROM " + RetSqlName("SD1") + " "
	cQuery	+= "WHERE D1_FILIAL = '" + xFilial("SD1") + "' AND "
	cQuery	+= "D1_DTDIGIT < '" + Dtos(dUltFec) + "' AND "		
	If !lRgEspSt
		cQuery	+= "D1_BRICMS > 0 AND "
	Endif
	cQuery	+= "D1_TIPO IN('P','I','C') AND "		
	cQuery	+= "D1_NFORI = '" + cDoc + "' AND "
	cQuery	+= "D1_SERIORI = '" + cSerie + "' AND "	
	cQuery	+= "D1_ITEMORI = '" + cItem + "' AND "
	cQuery	+= "D_E_L_E_T_= ' ' "
	cQuery	:= ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	For nX := 1 To Len(aStru)
		If ( aStru[nX][2] <> "C" )
			TcSetField(cAlias,aStru[nX][1],aStru[nX][2],aStru[nX][3],aStru[nX][4])
		EndIf
	Next nX
#ELSE
	dbSelectArea(cAlias)
	dbSetOrder(nRetInd+1)
	dbSeek(cDoc+cSerie+cItem)
#ENDIF

While !Eof() .And. (cAlias)->(D1_NFORI+D1_SERIORI+D1_ITEMORI) == (cDoc+cSerie+cItem)

	lMonta88 := .T.
	If lRgEspSt
		lMonta88 := RetMonta88((cAlias)->D1_BRICMS,(cAlias)->D1_SERIE,;
				(cAlias)->D1_DOC,(cAlias)->D1_FORNECE,(cAlias)->D1_LOJA,;
				(cAlias)->D1_ITEM,(cAlias)->D1_COD,lUsaSFT)
	Endif

	If lMonta88        
		nValIcms	+= (cAlias)->D1_VALICM		//ICMS PROPRIO
		nIcmsRet	+= (cAlias)->D1_ICMSRET		//ICMS ST
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Armazena o item da nota fiscal que foi processado para composicao do estoque de ST³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cChave := (cAlias)->D1_FILIAL+(cAlias)->D1_DOC+(cAlias)->D1_SERIE+(cAlias)->D1_FORNECE+(cAlias)->D1_LOJA+(cAlias)->D1_COD+(cAlias)->D1_ITEM
		If aScan(aNFsProc,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7]==cChave}) == 0
			Aadd(aNFsProc,{(cAlias)->D1_FILIAL,(cAlias)->D1_DOC,(cAlias)->D1_SERIE,(cAlias)->D1_FORNECE,(cAlias)->D1_LOJA,(cAlias)->D1_COD,(cAlias)->D1_ITEM})
		Endif
	Endif

	dbSelectArea(cAlias)
	dbSkip()
Enddo

#IFDEF TOP
	dbSelectArea(cAlias)
	dbCloseArea()
#ENDIF

Return Nil

Static Function RetCmpDel (cLinhaTxt, cDelimitador, nCmpDel)
Local	nX		:=	0
Local	nDel	:=	0
Local	cCampo	:=	""
//
For nX := 1 To Len (cLinhaTxt)
	cCampo	+=	SubStr (cLinhaTxt, nX, 1)
	If (cDelimitador$cCampo) .Or. (CHR (13)$cCampo)
		nDel++
		If (nDel==nCmpDel)
			cCampo:= substr(cCampo,1,len(cCampo)-1)
			Exit
		Else
			cCampo	:=	""
		EndIf
	EndIf
Next nX
Return (cCampo)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |TrbConso  ºAutor  ³Gustavo             º Data ³  05/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Crio TRB conforme estrutura do registro contida no INI.     º±±
±±º          ³Esta rotina eh somente utilizado para inis que possuem a    º±±
±±º          ³ clausula (CONSOLIDADO), para que seja processado o bloco   º±±
±±º          ³ para o range de filiais apontado nesta clausula.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TrbConso (nNewDel, nNivel, aStru, cChaveCons, aArqNew)
Local	lRet		:=	.T.
Local	nX			:=	0
Local	aStruXZ		:=	{}
Local	cChave		:=	""
Local	cCampo		:=	""
Local	cTipo		:=	""
Local	nTamanho	:=	0
Local	nDecimal	:=	0
Local	cNomeTrb	:=	""
//
If (nNewDel==1)
	cNomeTrb	:=	"XZ"+StrZero (nNivel, 1, 0)
	//
	For nX := 1 To Len (aStru[nNivel])
		cCampo		:=	AllTrim (aStru[nNivel][nX][1])
		cTipo		:=	AllTrim (aStru[nNivel][nX][2])
		nTamanho	:=	aStru[nNivel][nX][3]
		nDecimal	:=	aStru[nNivel][nX][4]
		aAdd (aStruXZ, {cCampo, cTipo, nTamanho, nDecimal})
		//
		If (AllTrim (cCampo)$cChaveCons)
			If ("N"$cTipo)
				cChave	+=	"StrZero ("+cCampo+","+StrZero (nTamanho, 3, 0)+","+StrZero (nDecimal, 2, 0)+")+"

			ElseIf ("C"$cTipo)
				cChave	+=	cCampo+"+"

			ElseIf ("D"$cTipo)
				cChave	+=	"DTOS ("+cCampo+")+"
			EndIf
		EndIf
	Next nX
	cChave	:=	Left (cChave, Len (cChave)-1)	//Tiro o mais do final
	//
	cArq	:=	CriaTrab (aStruXZ)
	DbUseArea (.T., __LocalDriver, cArq, cNomeTrb)
	IndRegua (cNomeTrb, cArq, cChave,,,Nil,.F.)
	//
	aArqNew	:=	{cNomeTrb, cArq}
Else
	dbSelectArea(aArqNew[1])
	dbCloseArea()
	Ferase(aArqNew[2]+GetDBExtension())
	Ferase(aArqNew[2]+OrdBagExt())
	//
	aArqNew	:=	{}
EndIf
Return (lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |ConsoFil  ºAutor  ³Gustavo             º Data ³  05/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Alimento o TRB gerado pela funcao TrbConso acumulando con-  º±±
±±º          ³ a chave apontada na clausula (CONSOLIDADO).                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ConsoFil (aArqNew, cChaveCons, nNivel, aStru, aConteudo, cCmpGrvCon)
Local	lRet	:=	.T.
Local	nCntFor		:=	0
Local	uConteudo
Local	cString		:=	""
Local	aGrava		:=	{}
Local	aAcumula	:=	{}
Local	cChave		:=	""

For nCntFor := 1 To Len (aStru[nNivel])
	uConteudo 	:= 	&(aConteudo[nNivel][nCntFor])
	cCampo		:=	AllTrim (aStru[nNivel][nCntFor][1])
	cTipo		:=	aStru[nNivel][nCntFor][2]
	//
	Do Case
	Case (cTipo == "N")
		If ( uConteudo == Nil )
			uConteudo := 0
		EndIf
		cString	:=	Str (uConteudo, aStru[nNivel][nCntFor][3], aStru[nNivel][nCntFor][4])

	Case (aStru[1][nCntFor][2]=="D")
		If (uConteudo==Nil)
			uConteudo := dDataBase
		EndIf
		cString	:=	PadR (Dtos (uConteudo), aStru[nNivel][nCntFor][3])

	Case (cTipo=="C")
		If (uConteudo==Nil)
			uConteudo := ""
		EndIf
		cString := PadR (uConteudo, aStru[nNivel][nCntFor][3])

	EndCase
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifico se o conteudo (cString) faz parte da chave de pesquisa pelo indice criado no TRB³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cCampo$cChaveCons)
		cChave	+=	cString
		aAdd (aGrava, {cCampo, uConteudo})
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifico se o conteudo mesmo nao fazendo parte do indice deve ser gravado no Reclock(.T.)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf (cCampo$cCmpGrvCon)
		aAdd (aGrava, {cCampo, uConteudo})
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gravo os Reclock (.F.), acumuladores de valores³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		aAdd (aAcumula, {cCampo, uConteudo})
	EndIf
Next nCntFor
//
DbSelectArea (aArqNew[1])
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faco a inclusao no TRB conforme chave³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(aArqNew[1])->(DbSeek(cChave))
	RecLock (aArqNew[1], .T.)
	For nCntFor := 1 To Len (aGrava)
		(aArqNew[1])->(FieldPut (&(aArqNew[1]+"->(FieldPos('"+aGrava[nCntFor][1]+"'))"), aGrava[nCntFor][2]))
	Next nCntFor
Else
	RecLock (aArqNew[1], .F.)
EndIf
For nCntFor := 1 To Len (aAcumula)
	(aArqNew[1])->&(aAcumula[nCntFor][1])	+=	aAcumula[nCntFor][2]
Next nCntFor
MsUnLock ()
Return (lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |GeroConso ºAutor  ³Gustavo             º Data ³  05/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faco While no TRB criado e alimentado que servira de base   º±±
±±º          ³ para a gravacao da funcao GrvBuffer com o TRB ja consolidadoº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³nHandle -> Handle do txt para gravacao.                     º±±
±±º          ³aDelimit -> Flags para a inclusao dos delimitadores         º±±
±±º          ³aStru -> Estrutura do arquivo TRB criado.                   º±±
±±º          ³aArqNew -> Alias e Nome Fisico do TRB criado.               º±±
±±º          ³aAlias -> Alias apontado no INI para o bloco (SOMENTE UTI-  º±±
±±º          ³ LIZADO PARA MOSTRAR O HELP NA TELA, POIS OS VALORES JA ESTAOº±±
±±º          ³ ACUMULADOS NO TRB CRIADO)                                  º±±
±±º          ³aConteudo -> Conteudo apontado no INI para o bloco (SOMENTE º±±
±±º          ³ UTILIZADO PARA MOSTRAR O HELP NA TELA, POIS OS VALORES JA  º±±
±±º          ³ ESTAO ACUMULADOS NO TRB CRIADO)                            º±±
±±º          ³aPosReg -> Conteudo apontado no INI para a clausula (POSREG)º±±
±±º          ³aContReg -> Conteudo apontado no INI para a clausula (CONT) º±±
±±º          ³cMaskVlr -> Mascara padrao para os campos valores apontado  º±±
±±º          ³ no INI atraves da clausula (MASKVLR)                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeroConso (nHAndle, aDelimit, aStru, aArqNew, aAlias, aConteudo, aPosReg, aContReg, cMaskVlr)
Local	lRet	:=	.T.
//
DbSelectArea (aArqNew[1])
(aArqNew[1])->(DbGoTop ())
//
While !(aArqNew[1])->(Eof ())
	//
	GrvBuffer (nHAndle, aDelimit, aStru, aArqNew, aAlias, aConteudo, aPosReg, aContReg, cMaskVlr)
	//
	(aArqNew[1])->(DbSkip ())
EndDo
Return (lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |GeroConso ºAutor  ³Gustavo             º Data ³  05/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gravacao do registro do TRB no meio-magnético               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³nHandle -> Handle do txt para gravacao.                     º±±
±±º          ³aDelimit -> Flags para a inclusao dos delimitadores         º±±
±±º          ³aStru -> Estrutura do arquivo TRB criado.                   º±±
±±º          ³aArqNew -> Alias e Nome Fisico do TRB criado.               º±±
±±º          ³aAlias -> Alias apontado no INI para o bloco (SOMENTE UTI-  º±±
±±º          ³ LIZADO PARA MOSTRAR O HELP NA TELA, POIS OS VALORES JA ESTAOº±±
±±º          ³ ACUMULADOS NO TRB CRIADO)                                  º±±
±±º          ³aConteudo -> Conteudo apontado no INI para o bloco (SOMENTE º±±
±±º          ³ UTILIZADO PARA MOSTRAR O HELP NA TELA, POIS OS VALORES JA  º±±
±±º          ³ ESTAO ACUMULADOS NO TRB CRIADO)                            º±±
±±º          ³aPosReg -> Conteudo apontado no INI para a clausula (POSREG)º±±
±±º          ³aContReg -> Conteudo apontado no INI para a clausula (CONT) º±±
±±º          ³cMaskVlr -> Mascara padrao para os campos valores apontado  º±±
±±º          ³ no INI atraves da clausula (MASKVLR)                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrvBuffer (nHAndle, aDelimit, aStru, aArqNew, aAlias, aConteudo, aPosReg, aContReg, cMaskVlr)
Local	cBuffer		:=	""
Local	nCntFor		:=	0
Local	cDelimit	:=	AllTrim (aDelimit[1])
//
If (Len (cDelimit)>1)
	If ("I"$SubStr (cDelimit, 2))
		cBuffer	+=	SubStr (cDelimit, 1, 1)
	EndIf
EndIf
//
For nCntFor := 1 To Len(aStru[1])
	cTipo		:=	ValType ((aArqNew[1])->&(aStru[1][nCntFor][1]))
	//
	//bError := ErrorBlock({|e| Help(" ",1,"NORMAERRO3",,aAlias[1]+"->"+aStru[1][nCntFor][1]+"|"+aConteudo[1][nCntFor],3,1) })
	bError := ErrorBlock({|e| Help(2,"6","NORMAERRO3",aAlias[1]+"->"+aStru[1][nCntFor][1]+"|"+aConteudo[1][nCntFor]) })
	//
	BEGIN SEQUENCE
		uConteudo := (aArqNew[1])->&(aStru[1][nCntFor][1])
		Do Case
		Case (aStru[1][nCntFor][2]=="N")
			If ( uConteudo == Nil )
				uConteudo := 0
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ`¿
			//³Quando possuir mascara apontada no INI, utilizo-a no transform para gravacao no TXT.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ`Ù
			If Empty (cMaskVlr) .Or. (aStru[1][nCntFor][4])==0
				uConteudo := NoRound (uConteudo*(10**(aStru[1][nCntFor][4])), aStru[1][nCntFor][4])

				If (!Empty (aDelimit[1]))
					cBuffer += Iif (Empty (AllTrim (Str (uConteudo,aStru[1][nCntFor][3]))), "", AllTrim (Str (uConteudo,aStru[1][nCntFor][3])))
				Else
					cBuffer += StrZero (uConteudo, aStru[1][nCntFor][3])
				EndIf
			Else
				cBuffer += AllTrim (Transform (uConteudo, cMaskVlr))
			EndIf

		Case (aStru[1][nCntFor][2]=="D")
			If (uConteudo==Nil)
				uConteudo := dDataBase
			EndIf
			cBuffer += PadR (Dtos (uConteudo), aStru[1][nCntFor][3])
		Case (aStru[1][nCntFor][2]=="C")
			If ( uConteudo == Nil )
				uConteudo := ""
			EndIf

			If (!Empty (aDelimit[1]))
				cBuffer += AllTrim (uConteudo)
			Else
				cBuffer += PadR (uConteudo, aStru[1][nCntFor][3])
			EndIf
		EndCase
	END SEQUENCE

	ErrorBlock(bError)

	If (Len (cDelimit)>1)
		If (nCntFor==Len (aStru[1]))
			If ("F"$SubStr (cDelimit, 2))
				cBuffer	+=	SubStr (cDelimit, 1, 1)
			EndIf
		Else
			If ("M"$SubStr (cDelimit, 2))
				cBuffer	+=	SubStr (cDelimit, 1, 1)
			EndIf
		EndIf
	EndIf

Next nCntFor
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a Gravacao da Linha                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cBuffer)
	FWrite(nHAndle,cBuffer+Chr(13)+Chr(10))
	If ( Ferror()!=0 )
		Help(" ",1,"NORMAERRO4")
	EndIf
EndIf
aEval(aPosReg[1],{|x| &(x) })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Incrementa o contador  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aContReg[1],{|x| &(x) })
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Guilherme Santos    º Data ³  28/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajuste das Perguntas no SX1                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA950                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local cPerg		:= "M4M100"

Local aHelpPor := { 'Seleciona as filiais desejadas. Se NAO',;
	'apenas a filial corrente sera afetada.',;
	'' }
Local aHelpSpa := { 'Selecciona las sucursales deseadas. Si',;
	'NO solamente la sucursal actual es',;
	'afectado.' }
Local aHelpEng := { 'Select desired branch offices. If NO',;
	'only current branch office will be',;
	'affected.' }

PutSx1( cPerg,                 ; //-- 01 - X1_GRUPO
	'06',                      ; //-- 02 - X1_ORDEM
	'Seleciona filiais?',      ; //-- 03 - X1_PERGUNT
	'¿Selecciona sucursales?', ; //-- 04 - X1_PERSPA
	'Select branch offices?',  ; //-- 05 - X1_PERENG
	'mv_ch6',                  ; //-- 06 - X1_VARIAVL
	'C',                       ; //-- 07 - X1_TIPO
	1,                         ; //-- 08 - X1_TAMANHO
	0,                         ; //-- 09 - X1_DECIMAL
	2,                         ; //-- 10 - X1_PRESEL
	'C',                       ; //-- 11 - X1_GSC
	'',                        ; //-- 12 - X1_VALID
	'',                        ; //-- 13 - X1_F3
	'',                        ; //-- 14 - X1_GRPSXG
	'',                        ; //-- 15 - X1_PYME
	'mv_par06',                ; //-- 16 - X1_VAR01
	'Sim',                     ; //-- 17 - X1_DEF01
	'Si',                      ; //-- 18 - X1_DEFSPA1
	'Yes',                     ; //-- 19 - X1_DEFENG1
	'',                        ; //-- 20 - X1_CNT01
	'Nao',                     ; //-- 21 - X1_DEF02
	'No',                      ; //-- 22 - X1_DEFSPA2
	'No',                      ; //-- 23 - X1_DEFENG2
	'',                        ; //-- 24 - X1_DEF03
	'',                        ; //-- 25 - X1_DEFSPA3
	'',                        ; //-- 26 - X1_DEFENG3
	'',                        ; //-- 27 - X1_DEF04
	'',                        ; //-- 28 - X1_DEFSPA4
	'',                        ; //-- 29 - X1_DEFENG4
	'',                        ; //-- 30 - X1_DEF05
	'',                        ; //-- 31 - X1_DEFSPA5
	'',                        ; //-- 32 - X1_DEFENG5
	aHelpPor,                  ; //-- 33 - HelpPor
	aHelpSpa,                  ; //-- 34 - HelpSpa
	aHelpEng,                  ; //-- 35 - HelpEng
	'')                         //-- 36 - X1_HELP

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FsGrvTmp  ³ Autor ³Eduardo Riera          ³ Data ³07.09.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de conversao de Array para arquivo temporario        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do arquivo temporario                          ³±±
±±³          ³ExpA2: Array com a seguinte estrutura                       ³±±
±±³          ³       [1] Registro                                         ³±±
±±³          ³       [1][n] Campos do arquivo                             ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FsGrvTmp(cAlias,aArray)

Local aArea := GetArea()
Local nX    := 0
Local nY    := 0

dbSelectArea(cAlias)

For nX := 1 To Len(aArray)
	RecLock(cAlias,.T.)
	For nY := 1 To Len(aArray[nX])
		FieldPut(nY,aArray[nX][nY])
	Next nY
	MsUnLock()	
Next nX

RestArea(aArea)
Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FsLoadTxt ³ Autor ³Eduardo Riera          ³ Data ³24.10.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de leitura de arquivo texto para anexar ao layout    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExC1: Arquivo texto                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Nome do arquivo texto com path                       ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FsLoadTXT(cFileImp)

Local cTexto     := ""
Local cNewFile   := ""
Local cExt       := "" 
Local cStartPath := GetSrvProfString("StartPath","")
cStartPath := StrTran(cStartPath,"/","\")
cStartPath +=If(Right(cStartPath,1)=="\","","\")

CpyT2S(cFileImp,cStartPath)
SplitPath(cFileImp,/*cDrive*/,/*cPath*/, @cNewFile,cExt)
cNewFile := cNewFile+cExt

FT_FUse(cNewFile)
FT_FGotop()
While ( !FT_FEof() )
	cTexto += FT_FREADLN()
	FT_FSkip()
EndDo
FT_FUse()
Return(cTexto)
                          
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RetNf 	³ Autor ³Andressa Fagundes      ³ Data ³19.12.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Funcao para retornar a quantidade de caracteres de acordo   ³±±
±±³          ³com o layout especificado(Usado para numero da Nota Fiscal) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExC1: Arquivo texto                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCampo: Nome do campo            				    	      ³±±
±±³          ³nDig:	Qtd de digitos de acordo com o layout 		          ³±±
±±³          ³cTipo: Tipo Caracter(C) ou Numerico(N) conforme layout      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function RetNf(cCampo,nDig,cTipo)

Local 	cRet	:=	""

Default nDig	:= TamSX3("F2_DOC")[1]
Default cCampo	:= ""
Default cTipo	:= ""

If cTipo = "N"
	cRet	:= Right(Replicate("0",nDig-Len(Alltrim(cCampo)))+Alltrim(cCampo),nDig)
Else
	cRet	:= Right(Alltrim(cCampo),nDig) //usar nos casos que o tamanho e menor que 9
Endif	

Return (cRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MontaXML 	³ Autor ³Mary C. Hergert        ³ Data ³03/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Funcao para retornar a linha em formato XML (tags)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1 : linha em xml                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : Tag a ser apresentada   				    	      ³±±
±±³          ³ExpC2 : Campo a ser apresentado na Tag (conteudo)           ³±±
±±³          ³ExpC3 : Tipo do campo                                       ³±±
±±³          ³ExpN4 : Tamanho do campo                                    ³±±
±±³          ³ExpN5 : Decimais do campo                                   ³±±
±±³          ³ExpC6 : Mascara do campo                                    ³±±
±±³          ³ExpN7 : Deslocamento inicial da tag (identacao)             ³±±
±±³          ³ExpL8 : Se apresenta a Tag inicial <>                       ³±±
±±³          ³ExpL9 : Se apresenta a Tag final </>                        ³±±
±±³          ³ExpLA : Se inclui a quebra de linha chr(13) + chr(10)       ³±±
±±³          ³ExpLB : Atributo de TAG                                     ³±±
±±³          ³ExpLC : Se apresenta Tag caracter com acentos               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function MontaXML(cTag,cCampo,cTipo,nTam,nDec,cMask,nDesloc,lTagIn,lTagFim,lQuebra,cAtrib,lAcento)

Local cXML 		:= ""
Local cAuxCampo := ""
Local cAuxTam	:= ""
Local cAuxDec	:= ""
Local cDesloc	:= ""
Local cTagIni	:= ""
Local cTagFim	:= "" 

Default cTipo	:= "C"
Default nTam	:= 0
Default	nDec	:= 0   
Default	cMask	:= ""
Default nDesloc	:= 0
Default	lTagIn	:= .T.
Default	lTagFim	:= .T.
Default	lQuebra	:= .T.
Default cCampo	:= ""
Default	cAtrib	:= ""
Default lAcento	:=	.F.

cAuxTam	:= Replicate("9",nTam)
cAuxDec	:= Replicate("9",nDec)
cDesloc	:= Space(nDesloc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta as tags³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTagIn
	cTagIni	:= "<" + Alltrim(cTag)
	If !Empty(cAtrib)
		cTagIni	+= " " + Alltrim(cAtrib)
	EndIf
	cTagIni	+= ">"
Endif                                   
If lTagFim                           
	cTagFim	:= "</" + Alltrim(cTag) + ">"
Endif                                       

cAuxCampo := Alltrim(cCampo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Remove os acentos das strings³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipo == "C" .And. !lAcento 
	cAuxCampo := Alltrim(Upper(NoAcento(AnsiToOem(AllTrim(cAuxCampo)))))
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a mascara passada como parametro ou mascara padrao    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cMask)
	cAuxCampo := Transform(cCampo,cMask)
Else
	If cTipo == "N"                      
		cAuxCampo := Transform(cCampo,"@E"+cAuxTam+"."+cAuxDec)
	Endif
	If cTipo == "D"
		cAuxCampo := dToS(cCampo)
	Endif
Endif
        
cAuxCampo := Alltrim(cAuxCampo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a linha XML: deslocamento inicial da linha + Tag Inicial + campo a ser apresentado + Tag Final³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXML := cDesloc + cTagIni + cAuxCampo + cTagFim

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Insere o <enter> para quebrar linha³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQuebra 
	cXML  	:= cXML + Chr(13) + Chr(10)
Endif

Return cXML            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FormDate  ºAutor  ³                    º Data ³  31/05/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte data no formato dd/mm/aaaa                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MATA950                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FormDate(dData)

Return StrZero(Day(dData),2)+ "/" + StrZero(Month(dData),2)+ "/" + StrZero(Year(dData),4) 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³MsgNFSe   ºAutor  ³Wellington A Santos º Data ³  13/01/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna mensagem tipo 3 do parametro MV_NFESERV             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MATA950                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function MsgNFSe(cF2_FILIAL,cF2_DOC,cF2_SERIE,cF2_PESSOA,cF2_CODISS,lNota, cTipoMsg, cCodMun)
Local aAreaSF2 := SF2->( GetArea() )
Local aAreaSD2 := SD2->( GetArea() )
Local aAreaSD22:= {}
Local aAreaSF4 := SF4->( GetArea() )
Local aAreaSE1 := SE1->( GetArea() )
Local aAreaSB1 := SB1->( GetArea() )
Local aAreaSX5 := SX5->( GetArea() )
Local cMesg    := ''
Local cCRLF	   := GetMV("MV_QRNFSE")
Local nAgrup   := AllTrim( GetMv("MV_AGRSERV") )
Default lNota := .F.
Default cTipoMsg := ""
Default cCodMun := ""
If Empty(cCRLF)
	cCRLF:= SmQuebra(cCodMun)
EndIf
If lNota
	cCRLF    := Chr(13)
EndIf
SD2->( DbSetOrder(1) )
SF4->( DbSetOrder(1) )
SF2->( DbSetOrder(1) )
SB1->( DbSetOrder(1) )
If SD2->( MsSeek(cF2_FILIAL+cF2_DOC+cF2_SERIE+cF2_PESSOA ) ) .And. SF2->( MsSeek(cF2_FILIAL+cF2_DOC+cF2_SERIE+cF2_PESSOA ) )
	If !lNota .and. SX5->(dbSeek(xFilial("SX5")+"98"+SF3->F3_CODISS))
		If !(cTipoMsg $ '567')
			cMesg := AllTrim(SX5->X5_DESCRI) + cCRLF
		EndIf
	EndIf
	If cTipoMsg $ '5|7'
		aAreaSD22:= SD2->( GetArea() )
		If nAgrup == "2"
			cMesg := DiscServ(cF2_DOC, cF2_SERIE) + cCRLF
		Else
			Do While SD2->( D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA ) == cF2_FILIAL+cF2_DOC+cF2_SERIE+cF2_PESSOA
				If SB1->( MsSeek(xFilial("SB1") + SD2->D2_CODPROD ) )
					cMesg += AllTrim(SD2->D2_DESCRI) +  cCRLF
					//Imprime Descrição auxiliar do produto para Tipo 7  
					If(cTipoMsg=='7')
					 	cMesg += AllTrim(SB1->B1_DESCAUX) +  cCRLF 
					EndIf
				EndIf
				SD2->( DbSkip() )
			EndDo
		EndIf	
		RestArea(aAreaSD22)
	EndIf
	
	If SF4->( MsSeek(xFilial("SF4") + SD2->D2_TES ) ) .And. cTipoMsg <> '7'
		If SF4->F4_PISCOF <> '4'
			If ( SF4->F4_RETIRR == '1' .And. SF2->F2_IRRF > 0 )  		.Or. ;
				( SF4->F4_RETPIS == '1' .And. SF2->F2_VALPIS > 0 ) 	.Or. ;
				( SF4->F4_RETCOF == '1' .And. SF2->F2_VALCOF > 0 ) 	.Or. ;
				( SF4->F4_RETCSL == '1' .And. SF2->F2_VALCSLL > 0 )

				cMesg += STR0020 + cCRLF
				If SF4->F4_RETIRR == '1' .And. SF2->F2_IRRF > 0
					cMesg += "I.R.R.F.....:" + Transform(SF2->F2_IRRF,PesqPict("SF2","F2_IRRF")) + cCRLF
				EndIf
				If SF4->F4_RETPIS == '1' .And. SF2->F2_VALPIS > 0
					cMesg += "P.I.S.......:" + Transform(SF2->F2_VALPIS,PesqPict("SF2","F2_VALPIS")) + cCRLF
				EndIf
				If SF4->F4_RETCOF == '1' .And. SF2->F2_VALCOF > 0
					cMesg += "C.O.F.I.N.S.:" + Transform(SF2->F2_VALCOF,PesqPict("SF2","F2_VALCOF")) + cCRLF
				EndIf
				If SF4->F4_RETCSL == '1' .And. SF2->F2_VALCSLL > 0
					cMesg += "C.S.L.L.....:" + Transform(SF2->F2_VALCSLL,PesqPict("SF2","F2_VALCSLL")) + cCRLF
				EndIf 
			EndIf
		EndIf
		
		If SF4->F4_RETINS == '1' .And. SF2->F2_INSS > 0 
			If SF4->F4_RETINS == '1' .And. SF2->F2_INSS > 0
				cMesg += "I.N.S.S.....:" + Transform(SF2->F2_INSS,PesqPict("SF2","F2_INSS")) + cCRLF
			EndIf 
		Endif
		
	EndIf
EndIf

//E1_FILIAL+E1_PESSOA+E1_NUM+E1_PARCELA+E1_TIPO+E1_SERIE
SE1->( DbSetOrder(2) )

If !Empty(cMesg) .And. SF2->( Found() ) .And. SE1->( MsSeek(SF2->( xFilial("SE1")+F2_PESSOA+F2_DOC )) )
	Do While SE1->( !Eof()  .And. SF2->( xFilial("SE1")+F2_PESSOA+F2_DOC ) == SE1->( xFilial("SE1")+E1_PESSOA+E1_NUM ) )
		
		If SE1->( E1_SERIE + E1_TIPO ) == SF2->( F2_SERIE + "2" ) .And. cTipoMsg <> '7'
			//Verifica se existe mais de uma parcela, caso houver, imprime informação referente ao número da parcela.
			If(Empty(SE1->E1_PARCELA))
				cMesg += STR0018 + SE1->E1_NUM + STR0019 + Dtoc(SE1->E1_VENCTO) + "    R$: "  + AllTrim( Transform(SE1->(E1_VALOR-E1_VALIRRF),PesqPict("SE1","E1_VALOR"))) + cCRLF
			Else
				cMesg += STR0018 + SE1->E1_NUM + " - " + AllTrim(SE1->E1_PARCELA) + STR0019 + Dtoc(SE1->E1_VENCTO) + "    R$: "  + AllTrim( Transform(SE1->(E1_VALOR-E1_VALIRRF),PesqPict("SE1","E1_VALOR"))) + cCRLF
			EndIf
		EndIf
		SE1->( DbSkip() )
	EndDo	
EndIf
If cTipoMsg <> '6' .And. !Empty(cMesg) .And. SF2->( Found() )
	cMesg += MensNota(cCRLF)
EndIf
RestArea( aAreaSF2 )
RestArea( aAreaSD2 )
RestArea( aAreaSF4 )
RestArea( aAreaSE1 )
RestArea( aAreaSB1 )
RestArea( aAreaSX5 )
                                                                                                       	
Return cMesg


//-------------------------------------------------------------------
/*/{Protheus.doc} MensNota
Retorna a mensagem da NF, juntando a mensagem digitada com a padrão

@param cDelimiter Caracter delimitador
@param lDeliFinal Verdadeiro se vai ser colocado um delimitador no final
@param nLinTamMax Tamanho máximo da linha
@param nLinQtdMax Quantidade máxima de linhas

@return cRet Mensagem para a NF
@author Thiago Oliveira Santos
@since 25/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function MensNota(cDelimiter, lDeliFinal, nLinTamMax, nLinQtdMax)

Local cMsg       := ""
Local cRet       := ""
Local nCont      := 1
Local nCont2     := 1
Local nQtdLin    := 0
Local lQuebra    := .F.
Default cDelimiter := CRLF
Default nLinTamMax  := 0
Default nLinQtdMax  := 0
Default lDeliFinal := .F.

SF2->(MsSeek(SF3->(F3_FILIAL+F3_NFISCAL+F3_SERIE+F3_CLIEFOR)))

For nCont := 0 TO 5
	If !Empty(cMsg)
		cRet += cDelimiter
	EndIf

	If nCont == 0
		cMsg := StrTran(AllTrim(SF2->F2_MENNOTA), CHR(10), cDelimiter)
	Else
		cMsg := AllTrim(Formula(&("SF2->F2_MENPAD"+ALLTRIM(STR(nCont,3,0)))))
		If !Empty(cMsg)
			cMsg := cDelimiter + cMsg
		EndIf
	EndIf
	If nLinTamMax > 0
		aMsg := QuebraTexto(cMsg, nLinTamMax, " ")
		cMsg := ""
		lQuebra := .F.
		For nCont2 := 1 to Len(aMsg)
			If lQuebra
				cMsg += cDelimiter
				lQuebra := .F.
			EndIf
			If !Empty(aMsg[nCont2])
				cMsg += Alltrim(aMsg[nCont2])
				nQtdLin++
				If nLinQtdMax > 0 .and. nQtdLin >= nLinQtdMax
					Exit
				EndIf
				lQuebra := .T.
			EndIf
		Next
	Else
		nQtdLin++
	EndIf
	cRet += cMsg
	If nLinQtdMax > 0 .and. nQtdLin >= nLinQtdMax
		Exit
	EndIf
Next
IF lDeliFinal .and. !Empty(cMsg)
	cRet += cDelimiter
EndIf

Return cRet