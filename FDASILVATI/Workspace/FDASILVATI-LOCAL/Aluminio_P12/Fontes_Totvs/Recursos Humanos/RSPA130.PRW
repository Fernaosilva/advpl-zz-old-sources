#include "Protheus.ch"           
#Include "font.ch"
#Include "colors.ch"
#include "RSPA130.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RSPA130  ³    Autor   ³ Cristina Ogura        ³ Data ³ 25.08.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Realizacao de Testes.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RSPA130()                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RSPA130                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS      ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Emerson G.R.³24/05/04³xxxxxxxxxxx³Parametros para filtro de Browse.	   	   ³±±
±±³Luiz Gustavo|27/12/06³Melhor     ³ Inclusao da funcao MenuDef() para        ³±±  
±±³      	   ³--------³-----------³ versao 9.12                              ³±± 
±±³      	   ³--------³-----------³ versao 11.5                              ³±±  
±±³Emerson Camp³12/11/10³ 25954/2010³Ajuste para nova interface 11. Projeto    ³±±  
±±³      	   ³--------³           ³versão 11.5                               ³±± 
±±³Emerson     ³13/07/11³017081/2011³Atender a Nova Interface Totvs 11.5       ³±±
±±³Campos	   ³        ³           ³utilizando a funcao MsAdvSize( p/ flexibi-³±±
±±³            ³        ³           ³lidade  da tela de acordo com a resolucao)³±±
±±³Claudinei S.³28/12/11³025836/2011³Ajuste no tamanho do campo TRB_MEMO para  ³±±     
±±³            ³        ³     TDUIPM³respostas dissertativas.                  ³±±     
±±³Luis Artuso ³17/09/14³023289/2014³Ajuste no agendamento do teste para respei³±±     
±±³            ³        ³     TQCVYS³tar as datas,informadas no periodo: De/Ate³±± 
±±³Renan Borges³03/12/14³TRBG06		³Ajuste para montagem de avaliações de     ³±±
±±³            ³        ³			³acordo com a quantidade de questões, pré- ³±±
±±³            ³        ³			³determinada pelo tamanho do campo QQ_ITEM.³±±    
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RSPA130

Local aCores	:= {}
Local aAuxCor   := {}
Local _nX       := 0
Private cFiltraSQD	:= ""			//Variavel para filtro
Private aIndexSQD	:= {}			//Variavel Para Filtro
Private bFiltraBrw 	:= {|| Nil}		//Variavel para Filtro
Private oBrwSQD
Private cCadastro:=OemtoAnsi(STR0001) //"Testes"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina
Private aLegenda := {}
Private nOpMenu := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definiao de cores por usuarios      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCores  := { 	{ "SQD->QD_DATA==dDataBase .And. SQD->QD_OK!='S'",'BR_VERDE', "" },;
				{ "SQD->QD_DATA < dDataBase .And. SQD->QD_OK!='S'",'BR_AZUL', "" },;
				{ "SQD->QD_OK=='S'",'BR_VERMELHO', "" },;
				{ "SQD->QD_DATA > dDataBase" ,'BR_AMARELO', "" }}
					
If ExistBlock("RSP130LEG")
	aAuxCor := ExecBlock("RSP130LEG",.F.,.F.,{aCores} )
	If ValType(aAuxCor) == "A" .AnD. Len(aAuxCor) > 0
		aCores    := {}
		aLegenda  := {}
		For _nX := 1 To Len(aAuxCor)
			aAdd(aCores,   {aAuxCor[_nX,1], aAuxCor[_nX,2]})
			aAdd(aLegenda, {aAuxCor[_nX,2], If(Empty(aAuxCor[_nX,3]), "-", aAuxCor[_nX,3])})
		Next _nX  
	Endif
Endif

//Cria Perguntas
Rsp130SX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// mv_par01		- Curriculo De
// mv_par02		- Curriculo Ate
// mv_par03		- Data De
// mv_par04		- Data Ate
// mv_par05		- Situacao Teste 1-Aberto 2-Realizado 3-Ambos

Pergunte("RSP130",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SQD")
dbSetOrder(1)
  
//Monta o Browse
oBrwSQD:= FwMBrowse():New()
oBrwSQD:SetAlias( 'SQD' )
oBrwSQD:SetDescription(cCadastro) 		//"Testes"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array de Cores da Mbrowse											   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 
//Legenda	
BrwSQDLeg(@oBrwSQD, aCores)

//Menu
oBrwSQD:SetmenuDef( 'RSPA130' )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Inicializa o filtro                                                    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

cFiltraSQD 	:= 	"!Empty(SQD->QD_TESTE)"+;
				" .And. SQD->QD_CURRIC >= '"+mv_par01+"' .And. SQD->QD_CURRIC <= '"+mv_par02+"'"+;
				" .And. Dtos(SQD->QD_DATA) >= '"+Dtos(mv_par03)+"' .And. Dtos(SQD->QD_DATA) <= '"+Dtos(mv_par04)+"'"+;
				" .And. SQD->QD_OK $ '"+Iif( mv_par05 == 1, " N", Iif( mv_par05 == 2, "S", " SN" ) )+"'"

oBrwSQD:SetFilterDefault(cFiltraSQD)

oBrwSQD:Activate()

    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndFilBrw("SQD",aIndexSQD)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A130Aciona³ Autor ³ Cristina Ogura       ³ Data ³ 25.08.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Aciona o teste que sera executado pelo candidato.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A130Aciona(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RSPA130                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A130Aciona(cAlias,nReg,nOpcx)

Local oDlg, oLbx, oFont, oBtn1, oBtn2, oGroup, oGroup1
Local aMSG		:= Array(4)
Local dData 	:= dDataBase
Local cNome		:= ""
Local cVar		:= ""
Local cMsg		:= GetMV("MV_RSPMSG")
Local aRet		:= {}
Local cArqTab	:= ""
Local nSavRec	:= 0
Local nOrder 	:= IndexOrd()
Local nx 		:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aAdv1Size		:= {}
Local aInfo1AdvSize	:= {}
Local aObj1Size		:= {}	
Local aObj1Coords 	:= {}	
Local aAdv2Size		:= {}
Local aInfo2AdvSize	:= {}
Local aObj2Size		:= {}	
Local aObj2Coords 	:= {}	
Local aAdv3Size		:= {}
Local aInfo3AdvSize	:= {}
Local aObj3Size		:= {}	
Local aObj3Coords 	:= {}	
Local aAdv4Size		:= {}
Local aInfo4AdvSize	:= {}
Local aObj4Size		:= {}	
Local aObj4Coords 	:= {}
Local nTamItem		:= TamSx3("QQ_ITEM")[1] // Tamanho do campo item da tabela SQQ, que é o limitador de questões por avaliação.

Private oBrw13, oOK, oNOK, oRadio , oScroll
Private nListBox:= 0 
Private nSeq	:= 0 
Private nSeqAnt := 1
Private aAltern	:= {}
Private aListBox:= {}
Private aFinal	:= {}
Private aRad	:= {}
Private cCurric	:= SQD->QD_CURRIC
Private cMemo 	:= ""		
Private aCampos	:= {}
Private cArq	:= ""	//Arquivo temporario TRB

#IFDEF TOP
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	EndFilBrw("SQD",aIndexSQD)
	aIndexSQD := {}
#ENDIF

oOk := LoadBitmap( GetResources(), "LBOK" )
oNo := LoadBitmap( GetResources(), "LBNO" )

aFill(aMSG,Space(90))

If SQD->QD_OK == "S"
	Help("",1,"A130OK")			// Este candidato ja executou estes deste verifique outro teste a ser executado
	
	#IFDEF TOP
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Eval(bFiltraBrw)
	#ENDIF 

	dbSelectArea("SQD")
	dbSetOrder(nOrder)
	Return .F.
EndIf

nSavRec:= RecNo()

// Busca o nome do candidato
dbSelectArea("SQG")
dbSetOrder(1)
If dbSeek(xFilial("SQG")+SQD->QD_CURRIC)
	cNome:= SQG->QG_NOME
EndIf

// Monta o listbox com os teste do candidato
dbSelectArea("SQD")
dbSetOrder(2)
dbSeek(xFilial("SQD")+cCurric)
While !Eof() .And. xFilial("SQD")+cCurric ==;
						 SQD->QD_FILIAL+SQD->QD_CURRIC
							 
	If SQD->QD_OK == "S" .Or. DtoS(SQD->QD_DATA) # DtoS(dData) .or. Empty(SQD->QD_TESTE)
		dbSkip()
		Loop
	EndIf								 
							 
	aRet:= RspxList(SQD->QD_TESTE)
	//1- Descricao   2- Qtde Questoes 3-Duracao 4- Cod.Teste
	Aadd(aListbox,{aRet[1],aRet[2],aRet[3],SQD->QD_TESTE})
	//1- Descricao   2- Qtde Questoes 3-Duracao 4- Tempo que levou 5- Qtde resolvida
	Aadd(aFinal,{aRet[1],aRet[2],aRet[3],"",""})
	dbSkip()
EndDo	

If Len(aListBox) <= 0
	dbGoto( nSavRec )
	Help("",1,"A130VAZIO")					// Nao existe nenhum candidato cadastrado no dia de hoje
	            
	#IFDEF TOP
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Eval(bFiltraBrw)
	#ENDIF 
	
	dbSelectArea("SQD")
	dbSetOrder(nOrder)
	
	Return .F.	
EndIf

If Val(aRet[2]) < 1  
	Help("",1,"A130QUEST") //Nao existe nenhuma questao cadastrada para o Teste
	#IFDEF TOP
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Eval(bFiltraBrw)
	#ENDIF 
	
	dbSelectArea("SQD")
	dbSetOrder(nOrder)
	
	Return .F.	
EndIf

// Monta o array com a mensagem a ser mostrada para o candidato
For nx:=1 To MLCount(cMsg,90)
	If nx > 4
		Exit
	EndIf	
	aMsg[nx]:=MemoLine(cMSG,90,nx,,.T.)
Next nx

// Monta o arquivo de trabalho para executar o teste
AADD(aCampos,{"TRB_TESTE"	,"C",003,0})	// Codigo do Teste
AADD(aCampos,{"TRB_SEQ"		,"C",nTamItem,0})	// Sequencia das questoes
AADD(aCampos,{"TRB_QUESTA"	,"C",003,0})	// Codigo da Questao
AADD(aCampos,{"TRB_TOPICO"	,"C",003,0})	// Codigo do Topico  
AADD(aCampos,{"TRB_DQUEST"	,"M",010,0})	// Descricao da Questao
AADD(aCampos,{"TRB_ALTERN"	,"C",002,0})	// Codigo da Alternativa
AADD(aCampos,{"TRB_DALTER"	,"C",250,0})	// Descricao da Alternativa
AADD(aCampos,{"TRB_PERCEN"	,"N",006,2})	// Percentual de correcao
AADD(aCampos,{"TRB_RESPOS"	,"N",001,0})	// Resposta 1= se nao marcou 2= se marcou 3= se for memo
AADD(aCampos,{"TRB_MEMO"	,"C",4000,0})	// Resposta dissertativa
AADD(aCampos,{"TRB_TIPOBJ"	,"C",001,0})	// Tipo de Objeto das Respostas
AADD(aCampos,{"TRB_QTRESP"	,"N",002,0})	// Qtde. Maxima de Respostas
AADD(aCampos,{"TRB_TIPO"	,"C",003,0})	// Tipo de Avaliacao
            
RspCriaTRB()

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize( , .T., 390)
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }					 
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aAdd( aObjCoords , { 000 , 060 , .T. , .F. } )
aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )

aAdv1Size    := aClone(aObjSize[1])
aInfo1AdvSize    := { aAdv1Size[2] , aAdv1Size[1] , aAdv1Size[4] , aAdv1Size[3] , 5 , 1 }
aAdd( aObj1Coords , { 080 , 000 , .T. , .T. } )
aAdd( aObj1Coords , { 002 , 000 , .F. , .T. } )
aAdd( aObj1Coords , { 050 , 000 , .F. , .T. } )
aObj1Size := MsObjSize( aInfo1AdvSize , aObj1Coords, .T., .T. )

aAdv2Size    := aClone(aObjSize[2])
aInfo2AdvSize    := { aAdv2Size[2] , aAdv2Size[1] , aAdv2Size[4] , aAdv2Size[3] , 5 , 2 }
aAdd( aObj2Coords , { 080 , 000 , .T. , .T. } )
aAdd( aObj2Coords , { 002 , 000 , .F. , .T. } )
aAdd( aObj2Coords , { 050 , 000 , .F. , .T. } )
aObj2Size := MsObjSize( aInfo2AdvSize , aObj2Coords, .T., .T. )

aAdv3Size    := aClone(aObj1Size[1])
aInfo3AdvSize    := { aAdv3Size[2] , aAdv3Size[1] , aAdv3Size[4] , aAdv3Size[3] , 10 , 10 }
aAdd( aObj3Coords , { 000 , 010 , .T. , .F. } )
aAdd( aObj3Coords , { 000 , 000 , .T. , .T., .T. } )
aObj3Size := MsObjSize( aInfo3AdvSize , aObj3Coords)

aAdv4Size    := aClone(aObj2Size[1])
aInfo4AdvSize    := { aAdv4Size[2] , aAdv4Size[1] , aAdv4Size[4] , aAdv4Size[3] , 5 , 1 }
aAdd( aObj4Coords , { 000 , 010 , .T. , .F. } )
aAdd( aObj4Coords , { 000 , 010 , .T. , .F. } )
aAdd( aObj4Coords , { 000 , 010 , .T. , .F. } )
aAdd( aObj4Coords , { 000 , 010 , .T. , .F. } )
aAdd( aObj4Coords , { 000 , 010 , .T. , .F. } )
aObj4Size := MsObjSize( aInfo4AdvSize , aObj4Coords)

DEFINE FONT oFont 	NAME "Arial Negrito" SIZE 0,-11
DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0005) From aAdvSize[7],0 To aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL//"Efetuar Teste"

	@ aObj1Size[1,1], aObj1Size[1,2] GROUP oGroup TO aObj1Size[1,3],aObj1Size[1,4] LABEL "" OF oDlg PIXEL
	oGroup:oFont:= oFont		
	@ aObj3Size[1,1], aObj3Size[1,2] 		SAY OemToAnsi(STR0006) 		SIZE 70,10 OF oDlg PIXEL FONT oFont  //"Candidato:"
	@ aObj3Size[1,1], aObj3Size[1,2]+50 	SAY cCurric+" - "+cNome 	SIZE 200,10 OF oDlg PIXEL FONT oFont 
	
   	@ aObj3Size[2,1], aObj3Size[2,2] LISTBOX oLbx VAR cVar ;
							FIELDS HEADERS 	OemtoAnsi(STR0007),;                         //"Teste"
											OemtoAnsi(STR0008),;                         //"Qtde Questoes"
											OemtoAnsi(STR0009) SIZE aObj3Size[2,3] ,aObj3Size[2,4] OF oDlg PIXEL //"Duracao" 
   	oLbx:SetArray(aListBox)
   	oLbx:bLine := { || {aListBox[oLbx:nAt,1],aListBox[oLbx:nAt,2],aListBox[oLbx:nAt,3]}}
	
	@ aObj2Size[1,1],aObj2Size[1,2] GROUP oGroup1 TO aObj2Size[1,3],aObj2Size[1,4] LABEL OemtoAnsi(STR0010) OF oDlg PIXEL //" Recados "
	oGroup1:oFont:= oFont
	
	@ aObj4Size[2,1], aObj4Size[2,2] SAY OemtoAnsi(Alltrim(aMSG[1]))	SIZE 280,7 OF oDlg PIXEL
	@ aObj4Size[3,1], aObj4Size[3,2] SAY OemtoAnsi(Alltrim(aMSG[2]))	SIZE 280,7 OF oDlg PIXEL
	@ aObj4Size[4,1], aObj4Size[4,2] SAY OemtoAnsi(Alltrim(aMSG[3]))	SIZE 280,7 OF oDlg PIXEL
	@ aObj4Size[5,1], aObj4Size[5,2] SAY OemtoAnsi(Alltrim(aMSG[4]))	SIZE 280,7 OF oDlg PIXEL
	
	@ aObj1Size[3,1]+05,aObj1Size[3,2]	BUTTON oBTN1 PROMPT OemtoAnsi(STR0011); //"INICIAR TESTE"
			 	SIZE 60,15 OF oDlg PIXEL ACTION (RspxCapa(),oDlg:End());
				FONT oFont 
				
	@ aObj1Size[3,1]+30,aObj1Size[3,2]	BUTTON oBTN2 PROMPT OemtoAnsi(STR0012); //"CANCELAR TESTE"
			 	SIZE 60,15 OF oDlg PIXEL ACTION oDlg:End();
				FONT oFont
				
ACTIVATE MSDIALOG oDlg

RspDelTRB()

DeleteObject(oOk)
DeleteObject(oNo)

#IFDEF TOP
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Eval(bFiltraBrw)
#ENDIF 

dbSelectArea("SQD")
dbGoTo(nSavRec)
dbSetOrder(nOrder)
 
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A130Leg       ³ Autor ³Emerson Grassi    ³ Data ³ 21.03.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aciona Legenda de cores da Mbrowse.				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A130Leg()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA130                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function a130Leg()

TrmLegenda(6,,, aLegenda)

Return(Nil)
   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Rsp130Perg    ³ Autor ³Emerson Grassi    ³ Data ³ 21/05/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aciona Perguntas para filtro do Browse.			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Rsp130SX1		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA130                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/                                    
Function Rsp130Perg()

Pergunte("RSP130",.T.)

cFiltraSQD 	:= 	"!Empty(SQD->QD_TESTE)"+;
				" .And. SQD->QD_CURRIC >= '"+mv_par01+"' .And. SQD->QD_CURRIC <= '"+mv_par02+"'"+;
				" .And. Dtos(SQD->QD_DATA) >= '"+Dtos(mv_par03)+"' .And. Dtos(SQD->QD_DATA) <= '"+Dtos(mv_par04)+"'"+;
				" .And. SQD->QD_OK $ '"+Iif( mv_par05 == 1, " N", Iif( mv_par05 == 2, "S", " SN" ) )+"'"
				
 
oBrwSQD:SetFilterDefault(cFiltraSQD)				



Return Nil
      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Rsp130SX1     ³ Autor ³Emerson Grassi    ³ Data ³ 21/05/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria perguntas no SX1.							          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Rsp130SX1		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA130                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/                                    
Static Function Rsp130SX1()
Local aSaveArea	:= GetArea()
Local cPerg		:= "RSP130"   
Local aRegs		:= {}
Local nTam		:= 0

dbSelectArea("SX1")
dbSetOrder(1)

If !(SX1->( dbSeek(cPerg+'01') ) )
	
	nTam := Len(SX1->X1_PERGUNT)

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³            Grupo  Ordem Pergunta Portugues    	Pergunta Espanhol  	  					Pergunta Ingles 				Variavel Tipo 	Tamanho 	Decimal 	Presel  GSC 	Valid                    Var01    	Def01          	DefSPA1    	DefEng1  	Cnt01   	Var02  		Def02    		DefSpa2		DefEng2		Cnt02  	Var03 		Def03   	DefSpa3 DefEng3  Cnt03  	Var04  		Def04     	DefSpa4    	DefEng4 Cnt04  			Var05  		Def05	 	DefSpa5 DefEng5 Cnt05   XF3     GrgSxg   	cPyme	 	aHelpPor	 aHelpEng	 aHelpSpa    cHelp    ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdd(aRegs,{cPerg ,"01"  ,PADR("Curriculo De ?"		,nTam),	PADR("¨De Curriculo ?"	,nTam),	PADR("From Resume ?"	,nTam)  ,"mv_ch1","C"	,6			,0			,0		,"G"	,						,"MV_PAR01"	,""				,""			,""			,""			,""			,""				,""			,""			,""		,""			,""			,""		,""		,""			,""			,""			,""			,""		,""				,""			,""			,""		,""		,""		,"SQG"	,""			,""			,{}			,{}			,{}			,''			})
	aAdd(aRegs,{cPerg ,"02"  ,PADR("Curriculo Ate ?"	,nTam),	PADR("¨A Curriculo ?"	,nTam),	PADR("To Resume ?"		,nTam)  ,"mv_ch2","C"	,6			,0			,0		,"G"	,"NAOVAZIO"				,"MV_PAR02"	,""				,""			,""			,"ZZZZZZ"	,""			,""				,""			,""			,""		,""			,""			,""		,""		,""			,""			,""			,""			,""		,""				,""			,""			,""		,""		,""		,"SQG"	,""			,""			,{}			,{}			,{}			,''			})
	aAdd(aRegs,{cPerg ,"03"  ,PADR("Data De ?"			,nTam),	PADR("¨De Fecha ?"		,nTam),	PADR("From Date ?"		,nTam)  ,"mv_ch3","D"	,8			,0			,0		,"G"	,						,"MV_PAR03"	,""				,""			,""			,""			,""			,""				,""			,""			,""		,""			,""			,""		,""		,""			,""			,""			,""			,""		,""				,""			,""			,""		,""		,""		,""		,""			,""			,{}			,{}			,{}			,''			})
	aAdd(aRegs,{cPerg ,"04"  ,PADR("Data Ate ?"			,nTam),	PADR("¨A Fecha ?"		,nTam),	PADR("To Date ?"		,nTam)  ,"mv_ch4","D"	,8			,0			,0		,"G"	,"NAOVAZIO"				,"MV_PAR04"	,""				,""			,""			,"31/12/04"	,""			,""				,""			,""			,""		,""			,""			,""		,""		,""			,""			,""			,""			,""		,""				,""			,""			,""		,""		,""		,""		,""			,""			,{}			,{}			,{}			,''			})
	aAdd(aRegs,{cPerg ,"05"  ,PADR("Situacao teste ?"	,nTam),	PADR("¨Situacao teste?",nTam),	PADR("Situacao teste ?"	,nTam)  ,"mv_ch5","N"	,1			,0			,1		,"C"	,						,"MV_PAR05"	,"Aberto"		,"Abierto"	,"Open"		,""			,""			,"Realizado"	,"Realizado","Accomp."	,""		,""			,"Ambos"	,"Ambos","Both"	,""			,""			,""			,""			,""		,""				,""			,""			,""		,""		,""		,""		,""			,""			,{}			,{}			,{}			,''			})
	
	ValidPerg(aRegs,cPerg )
	
EndIf

RestArea(aSaveArea)

Return Nil


/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ BrwSQDLeg		³Autor³  Mauricio MR     ³ Data ³15/09/2014 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Adiciona Legenda ao Browse da Aplicacao de Testes		    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³RSPA130                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   
Static Function BrwSQDLeg(oObjBrw, aCores) 
Local nLenCor	:=	0
Local nElem		:=	0

nLenCor:=Len(aCores)

For nElem:=1 To nLenCor 			
	oObjBrw:AddLegend( aCores[nElem,1],aCores[nElem,2],"")	
Next nElem

Return(Nil)

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³27/12/2006³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³RSPA130                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   

Static Function MenuDef()

 Local aRotina :=  	  { 	{ STR0002,"PesqBrw"		,0,1,,.F.},; //"Pesquisar" c/ Filtro
							{ STR0003,"A130Aciona"	,0,3},; //"Acionar"   
							{ STR0014,"Rsp130Perg"	,0,3},; //"Parametros"  							
						   	{ STR0013,"A130Leg"		,0,2,,.F.}}	 //"Legenda"

Return aRotina
