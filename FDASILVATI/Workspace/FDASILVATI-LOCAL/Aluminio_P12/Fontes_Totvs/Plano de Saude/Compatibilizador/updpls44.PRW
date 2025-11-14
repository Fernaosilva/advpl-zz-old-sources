#include "updpls44.ch"	
#include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ updpls44  ³ Autor ³ Diogo Ximenes         ³ Data ³ 14.02.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao das tabelas do PLS 							   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function updpls44()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}   
Local aRecnoSM0   := {}  
Local lOpen       := .F.  
Private nModulo   := 33  
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {} 
Private oMainWnd 
Private cCadastro := STR0001 // "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "updpls44"
Private cFNC      := " "
Private cRef      := STR0002 //"Ajuste Rerefente ao parcelamento de co-participacao"
Set Dele On      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0003)  //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0004)//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"")
aadd(aSays,STR0005 + cRef)  //"   Referência: "
aadd(aSays," ")
aadd(aSays, STR0006)   //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 230 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa calculo                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso(STR0007, STR0008, {STR0009, STR0010}) == 1//"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
          Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0011,STR0012,.F.)//"Processando", "Aguarde , processando preparação dos arquivos"
    Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSProc  ³ Autor ³ Diogo Ximenes         ³ Data ³ 19.01.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSProc(lEnd,aRecnoSM0,lOpen)

Local cTexto    := ''
Local cFile     := ""
Local cMask     := STR0013 //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local lSel      := .T.
Local cCodigo:= ""
	
ProcRegua(1)
IncProc(STR0014) //"Verificando integridade dos dicionários...."
ProcessMessage()

If lOpen
	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		DbSelectArea("SM0")
  		DbGotop()
 		SM0->(dbGoto(aRecnoSM0[nI,9]))
		 			
		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		Endif 
		lSel:=.T.   
		
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		cCodigo := SM0->M0_CODIGO
 		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0015 + aRecnoSM0[nI][2] + CHR(13) + CHR(10) //"Grupo Empresa: "
		
		ProcRegua(8)    
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Atualiza SXA                                                               |
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    IncProc(STR0016) //"Atualizando dicionário de folders..."
	    cTexto += Replicate("-",120) + CHR(13) + CHR(10)
	    cTexto += STR0017 + CHR(13) + CHR(10) //"SXA - dicionário de folders"
	    cTexto += " " + CHR(13) + CHR(10)
	    cTexto += PLSAtuSXA()           

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Atualiza SX2                                                               |
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    IncProc(STR0018) //"Atualizando SX2 - Dicionário de tabelas..."
	    cTexto += Replicate("-",120) + CHR(13) + CHR(10)
	    cTexto += STR0019 + CHR(13) + CHR(10) //"SX2 - Dicionário de Campos"
	    cTexto += " " + CHR(13) + CHR(10)
	    cTexto += PLSAtuSX2()   
	    
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Atualiza SIX                                                               |
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    IncProc(STR0020) //"Atualizando dicionário de indíces..."
	    cTexto += Replicate("-",120) + CHR(13) + CHR(10)
	    cTexto += STR0021 + CHR(13) + CHR(10) //"SIX - dicionário de indíces"
	    cTexto += " " + CHR(13) + CHR(10)
	    cTexto += PlsAtuSIX()
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Atualiza SX3                                                               |
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    IncProc(STR0022) //"Atualizando SX3 - Dicionário de Campos..."
	    cTexto += Replicate("-",120) + CHR(13) + CHR(10)
	    cTexto += STR0023 + CHR(13) + CHR(10) //"SX3 - Dicionário de Campos"
	    cTexto += " " + CHR(13) + CHR(10)
	    cTexto += PlsAtuSX3()   
	    
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 	    //³ Atualiza SXB                                                               |
 	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    IncProc("") //"Atualizando Dicionário de Consultas..."
	    cTexto += Replicate("-",120) + CHR(13) + CHR(10)
	    cTexto += "" + CHR(13) + CHR(10) //"SXB - Dicionário de Consultas"
	    cTexto += " " + CHR(13) + CHR(10)
	    cTexto += PLSAtuSXB()                                            
          			
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0024+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
			ProcessMessage()
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0025,STR0026+ aArqUpd[nx] + STR0027,{STR0028},2) //"Atenção!"###"Ocorreu um erro desconhecido durante a atualização da tabela: "###". Verifique a integridade do dicionário e da tabela."###"Continuar"
				cTexto += STR0029+aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "
			EndIf
			dbSelectArea(aArqUpd[nx])
	  
		Next nX										
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
	Next nI 
   
	If lOpen
		
		cTexto := STR0030+CHR(13)+CHR(10)+cTexto //"Log da atualização "
		if !lSel 
		cTexto+=STR0031 //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		DEFINE MSDIALOG oDlg TITLE STR0032 From 3,0 to 340,417 PIXEL //"Atualização concluída."
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue() } 
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
	
	EndIf 

EndIf

Return(.T.)        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXA ³ Autor ³ Microsiga			    ³ Data ³ 11/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXA()
LOCAL aSXA           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSXA	         := .F.
LOCAL cTexto         := ''
LOCAL cAlias         := ''

aEstrut:= { "XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}  

dbSelectArea("SXA")
SXA->(DbSetOrder(1))	//XA_ALIAS+XA_ORDEM

cTexto += STR0034 + CHR(13) + CHR(10) //"Foi incluído o folder BA1 - 7 (Regras de parcelamento)"
aAdd(aSXA,{	"BA1",;			// Alias
			"7",;						// Ordem
			STR0035,;	// Descric "Regras de parcelamento"
			"",;						// Descspa
			"",;						// Desceng
			"S"})						// Propri

DBSELECTAREA("SXA")             
ProcRegua(Len(aSXA))

SXA->(DbSetOrder(1))
//Retira a pasta Regras de parcelamento da tabela BQC
If MsSeek('BQC'+'9')
	SXA->(RecLock("SXA",.F.))
		SXA->(DbDelete())
	SXA->(MsUnLock())
EndIf

For i:= 1 To Len(aSXA)
	If !Empty(aSXA[i][1]+aSXA[i][2])
		If !MsSeek(aSXA[i][1]+aSXA[i][2])
			RecLock("SXA",.T.)
		Else
			RecLock("SXA",.F.)
		EndIf
		lSXA	:= .T.
		If !(aSXA[i,1]$cAlias)
			aAdd(aArqUpd,aSXA[i,1])
		EndIf
		For j:=1 To Len(aSXA[i])
			If FieldPos(aEstrut[j])>0 .And. aSXA[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSXA[i,j])
			EndIf
		Next j
		IncProc(STR0036+aSXA[i,1]+")") //"Atualizando Dicionário de Dados...("
		MsUnLock()
		IncProc(STR0037+aSXA[i,1]+")")//"Atualizando Dicionário de Dados...("
		ProcessMessage()
	EndIf
Next i

Return cTexto    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PlsAtuSX2³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSX2()
Local aArea 		:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aSX2  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.  
Local cPath			:= ""
Local cNome         := SM0->M0_CODIGO + "0"

cNome := Substr(RetSqlName("BA1"),4)
  
DbSelectarea("SX2")                                                                                    
SX2->( DbSetOrder(1) )     
SX2->( MsSeek("BAU") )
cPath := SX2->X2_PATH

AADD(aSX2,{"B76",cPath,"B76"+cNome,STR0038,STR0038,STR0038,"","C","E","E",00,"","B76_FILIAL+B76_CODCLI+B76_LOJA+B76_ANOBAS+B76_MESBAS","N",33,""}) //"Salário x Competencia"
AADD(aSX2,{"B77",cPath,"B77"+cNome,STR0039,STR0039,STR0039,"","C","E","E",00,"","B77_FILIAL+B77_CODINT+B77_CODEMP+B77_CONEMP+B77_VERCON+B77_SUBCON+B77_VERSUB+B77_ANOBAS+B77_MESBAS+B77_PARDE+B77_PARATE","N",33,""}) //"Reajuste de co-participacao"
AADD(aSX2,{"B78",cPath,"B78"+cNome,STR0040,STR0040,STR0040,"","C","E","E",00,"","","N",33,""}) //"Historico de Saldo"
AADD(aSX2,{"B79",cPath,"B79"+cNome,STR0041,STR0041,STR0041,"","C","E","E",00,"","B79_FILIAL+B79_CODIGO","N",33,""}) //"Parcelamento"
AADD(aSX2,{"B80",cPath,"B80"+cNome,STR0042,STR0042,STR0042,"","C","E","E",00,"","B80_FILIAL+B80_CODIGO+B80_CODINT+B80_CODEMP+B80_MATRIC+B80_TIPREG","N",33,""}) //"Detalhe Parcelamento"          
AADD(aSX2,{"B81",cPath,"B81"+cNome,STR0207,STR0207,STR0207,"","C","E","E",00,"","B81_FILIAL+B81_CODINT+B81_CODEMP+B81_CONEMP+B81_VERCON+B81_SUBCON+B81_VERSUB+DTOS(B81_VIGPA)+DTOS(B81_VIGFIM)","N",33,""}) //""Regras de parcelamento","

dbSelectArea("SX2")
dbSetOrder(1)

For i := 1 To Len(aSX2)

 dbSetOrder(1)
 lInclui := !DbSeek(aSX2[i, 1])
 If lInclui
 	cTexto += STR0043 + aSX2[i, 1] + CHR(13) + CHR(10) //"Incluída a tabela "
 Else 
 	cTexto += STR0044 + aSX2[i, 1] + CHR(13) + CHR(10) //"Alterada a tabela "
 EndIf
 
 RecLock("SX2", lInclui)
  For j := 1 to FCount()
   If j <= Len(aSX2[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aSX2[i,j] := SubStr(aSX2[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aSX2[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i

RestArea(aArea)

Return(cTexto)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PlsAtuSIX³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSIX()
Local aArea 		:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aSIX  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

AADD(aSIX,{"B76","1","B76_FILIAL+B76_CODCLI+B76_LOJA+B76_ANOBAS+B76_MESBAS","Filial+Cliente+Loja+Ano+Mes","","","S","","","S"})
AADD(aSIX,{"B77","1","B77_FILIAL+B77_CODINT+B77_CODEMP+B77_CONEMP+B77_VERCON+B77_SUBCON+B77_VERSUB+B77_ANOBAS+B77_MESBAS+B77_PARDE+B77_PARATE","Operadora+Empresa+Contrato+Versao+Subcontrato+Versao+Ano base+Mês base+Parcela de+ Parcela ate","","","S","","","S"})
AADD(aSIX,{"B78","1","B78_FILIAL+B78_CODINT+B78_CODEMP+B78_MATRIC+B78_TIPREG+B78_ANOBAS+B78_MESBAS","Operadora+Empresa+Matricula+Tipo registro+Ano+Mes","","","S","","","S"})    
AADD(aSIX,{"B79","1","B79_FILIAL+B79_CODIGO","Código","","","S","","","S"})
AADD(aSIX,{"B80","1","B80_FILIAL+B80_CODIGO+B80_CODINT+B80_CODEMP+B80_MATRIC+B80_TIPREG","Código+Operadora+Empresa+Matricula+Tipo registro","","","S","","","S"})
AADD(aSIX,{"B80","2","B80_FILIAL+B80_ANOBAS+B80_MESBAS+B80_CODINT+B80_CODEMP+B80_MATRIC+B80_TIPREG","Ano+Mes+Operadora+Empresa+Matricula+Tipo registro","","","S","","","S"})
AADD(aSIX,{"B81","1","B81_FILIAL+B81_CODINT+B81_CODEMP+B81_CONEMP+B81_VERCON+B81_SUBCON+B81_VERSUB+DTOS(B81_VIGPA)+DTOS(B81_VIGFIM)","Operadora+Empresa+Contrato+Versao+Subcontrato+Versao+Parcela de+ Parcela ate+Ano base+Mês base","","","S","","","S"})
AADD(aSIX,{"BK2","6","BK2_FILIAL+BK2_CODINT+BK2_CODEMP+BK2_MATRIC+BK2_TIPREG+BK2_ANO+BK2_MES","Operadora+Empresa+Matrícula+Tipo Registro+Ano+Mês","","","S","","","S"})

dbSelectArea("SIX")
dbSetOrder(1)

For i := 1 To Len(aSIX)

 If(Ascan(aArqUpd, aSIX[i,1]) == 0)
 	aAdd(aArqUpd, aSIX[i,1])
 EndIf

 dbSetOrder(1)
 lInclui := !DbSeek(aSIX[i, 1] + aSIX[i, 2])
 Iif(lInclui, cTexto += STR0045+aSIX[i, 1], cTexto += STR0046+aSIX[i, 1]) //"Incluído índice na tabela " ###"Alterado índice da tabela "
 cTexto += CHR(13) + CHR(10)
 If !lInclui
  TcInternal(60,RetSqlName(aSIX[i, 1]) + "|" + RetSqlName(aSIX[i, 1]) + aSIX[i, 2])
 Endif 

 RecLock("SIX", lInclui)
  For j := 1 to FCount()
   If j <= Len(aSIX[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aSIX[i,j] := SubStr(aSIX[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aSIX[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i

RestArea(aArea) 

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSX3 ³ Autor ³ Diogo Ximenes         ³ Data ³ 25/11/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX3                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX3()
Local aSX3          := {}
Local aEstrut       := {}
Local i             := 0
Local j             := 0
Local cTexto        := ""
Local cAlias        := ""
Local cReserv      	:= ''
Local nNivel       	:= 0
Local cOrdem		:= "00"
Local lSX3	        := .F.
    
aEstrut:= { 	"X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
				"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
				"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
				"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"	, "X3_PYME"}

cFilRes := Chr(128)+Chr(128)
cFilNiv := 1
cFilUsa	:= '€€€€€€€€€€€€€€'
cReserv	:= '‚A'
nNivel  := 1
cObrRes := Chr(129)+Chr(128)
cObrUsa := Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(176)
nObrNiv := 1    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B77..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("B77"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B77"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf				

SX3->(DbSetOrder(2))    
If ! SX3->(MsSeek("B77_FILIAL"))	
	cTexto += STR0047+ "B77_FILIAL" + CHR(13) + CHR(10)  //'Foi incluído o campo'
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B77_FILIAL" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B77_FILIAL" + CHR(13) + CHR(10) //'Foi alterado o campo'
EndIf    
   aAdd(aSX3,{	"B77",; //X3_ARQUIVO
      cOrdem,; 			//X3_ORDEM
      "B77_FILIAL",; 	//X3_CAMPO
      'C',; 			//X3_TIPO
      FWSIZEFILIAL(),; 	//X3_TAMANHO
      0,; 				//X3_DECIMAL
      STR0049,; 		//X3_TITULO //'Filial'
      STR0049,; 		//X3_TITSPA //'Filial'
      STR0049,; 		//X3_TITENG //'Filial'
      STR0050,; 		//X3_DESCRIC //'Filial'
      STR0050,; 		//X3_DESCSPA //'Filial'
      STR0050,; 		//X3_DESCENG //'Filial'
      '',; 				//X3_PICTURE
      '',; 				//X3_VALID
      "€€€€€€€€€€€€€€€",; //X3_USADO
      '',; 				//X3_RELACAO
      '',; 				//X3_F3
      cFilNiv,; 		//X3_NIVEL
      "şA",; 			//X3_RESERV
      '',; 				//X3_CHECK
      '',; 				//X3_TRIGGER
      'S',; 			//X3_PROPRI
      'N',;				//X3_BROWSE
      '',; 				//X3_VISUAL
      '',; 				//X3_CONTEXT
      '',; 				//X3_OBRIGAT
      '',; 				//X3_VLDUSER
      '',; 				//X3_CBOX
      '',; 				//X3_CBOXSPA
      '',; 				//X3_CBOXENG
      '',; 				//X3_PICTVAR
      '',; 				//X3_WHEN
      '',; 				//X3_INIBRW
      '033',; 			//X3_GRPSXG
      '',; 				//X3_FOLDER
      ' ',;				// X3_PYME
      '',;					// X3_CONDSQL
      '',;					// X3_CHKSQL
      'N',;				// X3_IDXSRV
      'N',;				// X3_ORTOGRA
      'N',;				// X3_IDXFLD
      '',;					//X3_TELA
      STR0150}) //HELP     //"Indica o Codigo da Filial do Sistema."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B77_CODINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B77_CODINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B77_CODINT"+ CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B77",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B77_CODINT",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0051,;			// Titulo  //Operadora
               STR0051,;         	// Titulo SPA
               STR0051,;           	// Titulo ENG
               STR0051,;   			// Descricao
               STR0051,;         	// Descricao SPA
               STR0051,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0151}) //HELP     //"Indica o Codigo da Operadora de Saude."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B77_CODEMP")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B77_CODEMP" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B77_CODEMP" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B77",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B77_CODEMP",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0052,;			// Titulo  //"Cod. Empresa"
               STR0052,;         	// Titulo SPA
               STR0052,;           	// Titulo ENG
               STR0053,;   			// Descricao  //"Codigo Empresa"
               STR0053,;         	// Descricao SPA
               STR0053,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0152}) //HELP     //"Indica o Código do Grupo Empresa."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B77_CONEMP")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B77_CONEMP" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B77_CONEMP" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B77",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B77_CONEMP",;       // Campo
               "C",;                // Tipo
               12,;					// Tamanho
               0,;                  // Decimal
               STR0054,;			// Titulo  //"Contrato"
               STR0054,;         	// Titulo SPA
               STR0054,;           	// Titulo ENG
               STR0054,;   			// Descricao
               STR0054,;         	// Descricao SPA
               STR0054,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0153}) //HELP     //"Indica o Código do Contrato."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B77_VERCON")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B77_VERCON" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B77_VERCON" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B77",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B77_VERCON",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               STR0055,;	   		// Titulo //"Versão Cont."
               STR0055,;        	// Titulo SPA
               STR0055,;        	// Titulo ENG
               STR0056,; 			// Descricao //"Versão Contrato"
               STR0056,;         	// Descricao SPA
               STR0056,;         	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0154}) //HELP     //"Indica a Versao do Contrato."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B77_SUBCON")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B77_SUBCON" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B77_SUBCON" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B77",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B77_SUBCON",;       // Campo
               "C",;                // Tipo
               9,;					// Tamanho
               0,;                  // Decimal
               STR0057,;	  		// Titulo  //"Subcontrato"
               STR0057,;       		// Titulo SPA
               STR0057,;       		// Titulo ENG
               STR0057,;   			// Descricao  
               STR0057,;       		// Descricao SPA
               STR0057,;       		// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0155}) //HELP     //"Indica o Codigo do SubContrato."


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B77_VERSUB")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B77_VERSUB" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B77_VERSUB" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B77",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B77_VERSUB",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               STR0058,;   			// Titulo  //"Versão Sub."
               STR0058,;         	// Titulo SPA
               STR0058,;           	// Titulo ENG
               STR0059,;			// Descricao  //"Versão Subcontrato"
               STR0059,;         	// Descricao SPA
               STR0059,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0156}) //HELP     //"Indica a Versao do SubContrato."


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B77_PARDE")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B77_PARDE" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B77_PARDE" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B77",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B77_PARDE",;       	// Campo
               "N",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0060,;			// Titulo  //"Parcela De"
               STR0060,;        	// Titulo SPA
               STR0060,;        	// Titulo ENG
               STR0061,;   			// Descricao  //"Parcela Inicial"
               STR0061,;        	// Descricao SPA
               STR0061,;        	// Descricao ENG
               "@E 9999",;			// Picture
               "M->B77_PARDE <= M->B77_PARATE .Or. Empty(M->B77_PARATE)",;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0157}) //HELP     //"Indica a Parcela Inicial."



SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B77_PARATE")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B77_PARATE" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B77_PARATE" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B77",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B77_PARATE",;      	// Campo
               "N",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0062,;	   		// Titulo  //"Parcela Até"
               STR0062,;         	// Titulo SPA
               STR0062,;           	// Titulo ENG
               STR0063,;   			// Descricao  //"Parcela Final"
               STR0063,;         	// Descricao SPA
               STR0063,;         	// Descricao ENG
               "@E 9999",;			// Picture
               "M->B77_PARDE <= M->B77_PARATE .Or. Empty(M->B77_PARATE)",;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0158}) //HELP     //"Indica a Parcela Final."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B77_MESBAS")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B77_MESBAS" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B77_MESBAS" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B77",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B77_MESBAS",;       // Campo
               "C",;                // Tipo
               2,;					// Tamanho
               0,;                  // Decimal
               STR0064,;			// Titulo  //"Mes Base"
               STR0064,;        	// Titulo SPA
               STR0064,;           	// Titulo ENG
               STR0064,;   	   		// Descricao
               STR0064,;         	// Descricao SPA
               STR0064,;           	// Descricao ENG
               "@99",;				// Picture
               "PL660WENR(1) .And. PL660WENR(3)",;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0159}) //HELP     //"Indica  o Mes Base."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B77_ANOBAS")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B77_ANOBAS" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B77_ANOBAS" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B77",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B77_ANOBAS",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0065,;			// Titulo  /"Ano Base"
               STR0065,;         	// Titulo SPA
               STR0065,;         	// Titulo ENG
               STR0065,;   			// Descricao
               STR0065,;         	// Descricao SPA
               STR0065,;           	// Descricao ENG
               "@9999",;			// Picture
               "PL660WENR(2) .And. PL660WENR(3)",;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0160}) //HELP     //"Indica o Ano Base."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B77_VLRREA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B77_VLRREA" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B77_VLRREA" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B77",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B77_VLRREA",;       // Campo
               "N",;                // Tipo
               9,;					// Tamanho
               6,;                  // Decimal
               STR0066,;	   		// Titulo  //"% Reajuste"
               STR0066,;         	// Titulo SPA
               STR0066,;           	// Titulo ENG
               STR0067,; 			// Descricao  //"Porcentagem do Reajuste"
               STR0067,;         	// Descricao SPA
               STR0067,;           	// Descricao ENG
               "@E 99.999999",;   		// Picture
               "M->B77_VLRREA <= 100  .And. PL660WENR(3)",;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0161}) //HELP     //"Indica a Porcentagem do Reajuste."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B77_PERDIA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B77_PERDIA" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B77_PERDIA" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B77",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B77_PERDIA",;       // Campo
               "N",;                // Tipo
               9,;					// Tamanho
               6,;                  // Decimal
               STR0068,; 	   		// Titulo  //"% Reaj./Dia"
               STR0068,;        	// Titulo SPA
               STR0068,;        	// Titulo ENG
               STR0069,; 			// Descricao  //"Porcentagem do Reajuste/Dia"
               STR0069,;        	// Descricao SPA
               STR0069,;        	// Descricao ENG
               "@E 99.999999",;	   		// Picture
               "",;					// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0162}) //HELP     //"Indica a Porcentagem do Reajuste/Dia."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B76..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("B76"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B76"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B76_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B76_FILIAL" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B76_FILIAL" + CHR(13) + CHR(10) 
EndIf    
	aAdd(aSX3,{ "B76",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B76_FILIAL",;       // Campo
               "C",;                // Tipo
               FWSIZEFILIAL(),;		// Tamanho
               0,;                  // Decimal
               STR0049,;			// Titulo  //"Filial"
               STR0049,;			// Titulo SPA
               STR0049,;           	// Titulo ENG
               STR0050,;   			// Descricao
               STR0050,;         	// Descricao SPA
               STR0050,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",; 	//X3_USADO
		      '',; 					//X3_RELACAO
		      '',; 					//X3_F3
		      cFilNiv,; 			//X3_NIVEL
		      "şA",; 				//X3_RESERV
		      '',; 			   		//X3_CHECK
		      '',; 			  		//X3_TRIGGER
		      'S',; 		   		//X3_PROPRI
		      'N',;			  		//X3_BROWSE
		      '',; 			  		//X3_VISUAL
		      '',; 			  		//X3_CONTEXT
		      '',; 			  		//X3_OBRIGAT
		      '',; 			  		//X3_VLDUSER
		      '',; 			  		//X3_CBOX
		      '',; 			  		//X3_CBOXSPA
		      '',; 			  		//X3_CBOXENG
		      '',; 			  		//X3_PICTVAR
		      '',; 			  		//X3_WHEN
		      '',; 			  		//X3_INIBRW
		      '033',; 		  		//X3_GRPSXG
		      '',; 			  		//X3_FOLDER
		      ' ',; 		  		//X3_PYME
		      '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0150}) //HELP     //"Indica o Codigo da Filial do Sistema."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B76_CODINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B76_CODINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B76_CODINT" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B76",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B76_CODINT",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0051,;			// Titulo  //Operadora
               STR0051,;         	// Titulo SPA
               STR0051,;           	// Titulo ENG
               STR0051,;   			// Descricao
               STR0051,;         	// Descricao SPA
               STR0051,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0151}) //HELP     //"Indica o Codigo da Operadora de Saude."


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B76_CODEMP")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B76_CODEMP" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B76_CODEMP" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B76",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B76_CODEMP",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0052,;	   		// Titulo  //"Cod. Empresa"
               STR0052,;         	// Titulo SPA
               STR0052,;           	// Titulo ENG
               STR0053,;   			// Descricao  //"Codigo Empresa"
               STR0053,;         	// Descricao SPA
               STR0053,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0152}) //HELP     //"Indica o Codigo do Grupo Empresa."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B76_MATRIC")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B76_MATRIC" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B76_MATRIC" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B76",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B76_MATRIC",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               STR0070,;	   		// Titulo  //"Matríula"
               STR0070,;         	// Titulo SPA
               STR0070,;         	// Titulo ENG
               STR0070,; 			// Descricao
               STR0070,;         	// Descricao SPA
               STR0070,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0163}) //HELP     //"Indica o Código da Matricula do Usuario."
		      
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B76_MESBAS")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B76_MESBAS" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B76_MESBAS" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B76",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B76_MESBAS",;       // Campo
               "C",;                // Tipo
               2,;					// Tamanho
               0,;                  // Decimal
               STR0064,;			// Titulo  //"Mes Base"
               STR0064,;         	// Titulo SPA
               STR0064,;         	// Titulo ENG
               STR0064,;   			// Descricao
               STR0064,;         	// Descricao SPA
               STR0064,;         	// Descricao ENG
               "@99",;				// Picture
               "PERTENCE('01,02,03,04,05,06,07,08,09,10,11,12')",;		// Valid
               cFilUsa,;            // Usado
               "",;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0159}) //HELP     //"Indica  o Mes Base."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B76_ANOBAS")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B76_ANOBAS" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B76_ANOBAS" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B76",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B76_ANOBAS",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0065,;			// Titulo  //"Ano Base"
               STR0065,;         	// Titulo SPA
               STR0065,;         	// Titulo ENG
               STR0065,;   			// Descricao
               STR0065,;         	// Descricao SPA
               STR0065,;           	// Descricao ENG
               "@9999",;			// Picture
               "LEN(ALLTRIM(M->B76_ANOBAS))==4",;		// Valid
               cFilUsa,;            // Usado
               "StrZero(Year(dDataBase),4)",;// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0160}) //HELP     //"Indica o Ano Base."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B76_VALSAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B76_VALSAL" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B76_VALSAL" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B76",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B76_VALSAL",;       // Campo
               "N",;                // Tipo
               9,;					// Tamanho
               2,;                  // Decimal
               STR0071,;			// Titulo  //"Salário"
               STR0071,;         	// Titulo SPA
               STR0071,;         	// Titulo ENG
               STR0071,; 			// Descricao
               STR0071,;         	// Descricao SPA
               STR0071,;         	// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "BA3->BA3_VALSAL",;    // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0164}) //HELP     //"Indica o Salário da Família."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B76_CONSOC")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B76_CONSOC" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B76_CONSOC" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B76",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B76_CONSOC",;       // Campo
               "N",;                // Tipo
               9,;					// Tamanho
               2,;                  // Decimal
               STR0072,;			// Titulo  //"Cont. Soc."
               STR0072,;         	// Titulo SPA
               STR0072,;          	// Titulo ENG
               STR0073,;			// Descricao  //"Contribuição Social"
               STR0073,;         	// Descricao SPA
               STR0073,;         	// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0165}) //HELP     //"Indica a Contribuição Social."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B76_SALCOM")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B76_SALCOM" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B76_SALCOM" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B76",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B76_SALCOM",;       // Campo
               "N",;                // Tipo
               9,;					// Tamanho
               2,;                  // Decimal
               STR0074,;	   		// Titulo  //"Sal. Comple."
               STR0074,;        	// Titulo SPA
               STR0074,;        	// Titulo ENG
               STR0075,;			// Descricao  //"Salário Complemento"
               STR0075,;        	// Descricao SPA
               STR0075,;        	// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0166}) //HELP     //"Indica o Salário Complemento."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B76_COTPAT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B76_COTPAT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B76_COTPAT" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B76",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B76_COTPAT",;       // Campo
               "N",;                // Tipo
               9,;					// Tamanho
               2,;                  // Decimal
               STR0076,;			// Titulo  //"Cota Patronal"
               STR0076,;        	// Titulo SPA
               STR0076,;        	// Titulo ENG
               STR0076,;   			// Descricao
               STR0076,;        	// Descricao SPA
               STR0076,;           	// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;	                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0167}) //HELP     //"Indica a Cota Patronal."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B76_CODCLI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B76_CODCLI" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B76_CODCLI" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B76",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B76_CODCLI",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               STR0207,;			// Titulo  //"Cliente"
               STR0207,;        	// Titulo SPA
               STR0207,;        	// Titulo ENG
               STR0208,;   			// Descricao	//"Código do Cliente"
               STR0208,;        	// Descricao SPA
               STR0208,;           	// Descricao ENG
               "@!",;	// Picture
               "ExistCpo('SA1',M->B76_CODCLI+IIF(!EMPTY(M->B76_LOJA),M->B76_LOJA,''),1)",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "SA1",;				// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "001",;              // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0236}) //HELP     //"Indica o código do cliente associado ao salário."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B76_LOJA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B76_LOJA" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B76_LOJA" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B76",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B76_LOJA",;       // Campo
               "C",;                // Tipo
               2,;					// Tamanho
               0,;                  // Decimal
               STR0209,;			// Titulo  //"Loja"
               STR0209,;        	// Titulo SPA
               STR0209,;        	// Titulo ENG
               STR0209,;   			// Descricao
               STR0209,;        	// Descricao SPA
               STR0209,;           	// Descricao ENG
               "@!",;				// Picture
               "ExistCpo('SA1',M->B76_CODCLI+M->B76_LOJA,1)",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "002",;              // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0237}) //HELP     //"Indica a loja do cliente associado ao salário."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B76_NOMCLI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B76_NOMCLI" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B76_NOMCLI" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B76",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B76_NOMCLI",;       // Campo
               "C",;                // Tipo
               40,;					// Tamanho
               0,;                  // Decimal
               STR0210,;			// Titulo  //"Nom Cli"
               STR0210,;        	// Titulo SPA
               STR0210,;        	// Titulo ENG
               STR0211,;   			// Descricao	//"Nome do Cliente"
               STR0211,;        	// Descricao SPA
               STR0211,;           	// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;	                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0238}) //HELP     //"Indica o nome do cliente associado ao salário."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B78..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("B78"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B78"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_FILIAL" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_FILIAL" + CHR(13) + CHR(10) 
EndIf    
	aAdd(aSX3,{ "B78",;				// Arquivo
              cOrdem,;				// Ordem
              "B78_FILIAL",;       	// Campo
              "C",;					// Tipo
              FWSIZEFILIAL(),;		// Tamanho
              0,;                  	// Decimal
              STR0049,;				// Titulo  //"Filial"
              STR0049,;				// Titulo SPA
              STR0049,;           	// Titulo ENG
              STR0050,;   			// Descricao
              STR0050,;         	// Descricao SPA
              STR0050,;           	// Descricao ENG
              "",;					// Picture
              "",;                 	// Valid
              "€€€€€€€€€€€€€€€",; 	//X3_USADO
		      '',; 					//X3_RELACAO
		      '',; 					//X3_F3
		      cFilNiv,; 			//X3_NIVEL
		      "şA",; 				//X3_RESERV
		      '',; 			   		//X3_CHECK
		      '',; 			  		//X3_TRIGGER
		      'S',; 		   		//X3_PROPRI
		      'N',;			  		//X3_BROWSE
		      '',; 			  		//X3_VISUAL
		      '',; 			  		//X3_CONTEXT
		      '',; 			  		//X3_OBRIGAT
		      '',; 			  		//X3_VLDUSER
		      '',; 			  		//X3_CBOX
		      '',; 			  		//X3_CBOXSPA
		      '',; 			  		//X3_CBOXENG
		      '',; 			  		//X3_PICTVAR
		      '',; 			  		//X3_WHEN
		      '',; 			  		//X3_INIBRW
		      '033',; 		  		//X3_GRPSXG
		      '',; 			  		//X3_FOLDER
		      ' ',; 		  		//X3_PYME
		      '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0150}) //HELP     //"Indica o Codigo da Filial do Sistema."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_CODINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_CODINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_CODINT" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_CODINT",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0051,;	   		// Titulo  //Operadora
               STR0051,;        	// Titulo SPA
               STR0051,;        	// Titulo ENG
               STR0051,;   	   		// Descricao
               STR0051,;        	// Descricao SPA
               STR0051,;        	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0151}) //HELP     //"Indica o Codigo da Operadora de Saude."


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_CODEMP")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_CODEMP" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_CODEMP" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_CODEMP",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0052,;			// Titulo  //"Cod. Empresa"
               STR0052,;         	// Titulo SPA
               STR0052,;           	// Titulo ENG
               STR0053,;   			// Descricao  //"Codigo Empresa"
               STR0053,;         	// Descricao SPA
               STR0053,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0152}) //HELP     //"Indica o Codigo do Grupo Empresa."
              
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_MATRIC")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_MATRIC" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_MATRIC" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_MATRIC",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               STR0070,;	   		// Titulo  //"Matríula"
               STR0070,;         	// Titulo SPA
               STR0070,;           	// Titulo ENG
               STR0070,; 	   		// Descricao
               STR0070,;         	// Descricao SPA
               STR0070,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0239}) //HELP     //"Indica o Código da Matricula do Usuario."
 
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_TIPREG")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_TIPREG" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_TIPREG" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_TIPREG",;       // Campo
               "C",;                // Tipo
               2,;					// Tamanho
               0,;                  // Decimal
               STR0077,;			// Titulo  //"Tipo Registro"
               STR0077,;         	// Titulo SPA
               STR0077,;         	// Titulo ENG
               STR0077,; 			// Descricao
               STR0077,;         	// Descricao SPA
               STR0077,;         	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0240}) //HELP     //"Indica o Tipo de Registro."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_MESBAS")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_MESBAS" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_MESBAS" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_MESBAS",;       // Campo
               "C",;                // Tipo
               2,;					// Tamanho
               0,;                  // Decimal
               STR0064,;			// Titulo  //"Mes Base"
               STR0064,;        	// Titulo SPA
               STR0064,;        	// Titulo ENG
               STR0064,;   			// Descricao
               STR0064,;         	// Descricao SPA
               STR0064,;           	// Descricao ENG
               "@99",;				// Picture
               "",;					// Valid
               cFilUsa,;            // Usado
               "",;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0159}) //HELP     //"Indica  o Mes Base."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_ANOBAS")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_ANOBAS" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_ANOBAS" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_ANOBAS",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0065,;			// Titulo  //"Ano Base"
               STR0065,;         	// Titulo SPA
               STR0065,;        	// Titulo ENG
               STR0065,;   			// Descricao
               STR0065,;        	// Descricao SPA
               STR0065,;        	// Descricao ENG
               "@9999",;			// Picture
               "",;					// Valid
               cFilUsa,;            // Usado
               "",;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0160}) //HELP     //"Indica o Ano Base."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_TIPOPE")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_TIPOPE" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_TIPOPE" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_TIPOPE",;       // Campo
               "C",;                // Tipo
               1,;					// Tamanho
               0,;                  // Decimal
               STR0078,;			// Titulo  //"Operação"
               STR0078,;        	// Titulo SPA
               STR0078,;        	// Titulo ENG
               STR0078,;			// Descricao
               STR0078,;        	// Descricao SPA
               STR0078,;        	// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "1=Cobrança;2=Amortização;3=Trans. Saldo;4=Devolução",;	// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0169}) //HELP     //"Indica a Operacao ."
		      
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_VALCOP")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_VALCOP" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_VALCOP" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_VALCOP",;       // Campo
               "N",;                // Tipo
               9,;					// Tamanho
               2,;                  // Decimal
               STR0079,;			// Titulo  //"Co-participação"
               STR0079,;         	// Titulo SPA
               STR0079,;           	// Titulo ENG
               STR0080,;			// Descricao //"Valor Co-Participação"
               STR0080,;         	// Descricao SPA
               STR0080,;           	// Descricao ENG
               "@E 9,999,999.9",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0170}) //HELP     //"Indica o Valor de Co-Participação."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_VALCOL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_VALCOL" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_VALCOL" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_VALCOL",;       // Campo
               "N",;                // Tipo
               9,;					// Tamanho
               2,;                  // Decimal
               STR0080,;			// Titulo  //"Co-Par Líqui"
               STR0080,;         	// Titulo SPA
               STR0080,;         	// Titulo ENG
               STR0081,;			// Descricao  //"Valor Co-Participação Líquido"
               STR0081,;         	// Descricao SPA
               STR0081,;         	// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0171}) //HELP     //"Indica o Valor Co-Participação Líquido."
               
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_VALSAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_VALSAL" + CHR(13) + CHR(10) 
   	cTexto += STR0031+ "B78_VALSAL" + CHR(13) + CHR(10)  //STR0048
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_VALSAL" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_VALSAL",;       // Campo
               "N",;                // Tipo
               9,;					// Tamanho
               2,;                  // Decimal
               STR0083,;			// Titulo  //"Saldo"
               STR0083,;         	// Titulo SPA
               STR0083,;         	// Titulo ENG
               STR0084,;			// Descricao //"Valor Saldo"
               STR0084,;         	// Descricao SPA
               STR0084,;         	// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0172}) //HELP     //"Indica o Valor do Saldo."
               
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_VALREA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_VALREA" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_VALREA" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_VALREA",;       // Campo
               "N",;                // Tipo
               9,;					// Tamanho
               2,;                  // Decimal
               STR0085,;			// Titulo  //"Reajuste"
               STR0085,;       		// Titulo SPA
               STR0085,;       		// Titulo ENG
               STR0086,;			// Descricao //"Valor Reajuste"
               STR0086,;         	// Descricao SPA
               STR0086,;           	// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0173}) //HELP     //"Indica o Valor do Reajuste."
               
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_QTDPAR")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_QTDPAR" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_QTDPAR" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_QTDPAR",;       // Campo
               "N",;                // Tipo
               04,;                 // Tamanho
               0,;                  // Decimal
               STR0087,;	   		// Titulo  //"Qtd. Par."
               STR0087,;         	// Titulo SPA
               STR0087,;           	// Titulo ENG
               STR0088,;			// Descricao  //"Quantidade de Parcelas"
               STR0088,;         	// Descricao SPA
               STR0088,;           	// Descricao ENG
               "@E 9,999",;			// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0174}) //HELP     //"Indica a Quantidade de Parcelas."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_VALACU")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_VALACU" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_VALACU" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_VALACU",;       // Campo
               "N",;                // Tipo
               9,;					// Tamanho
               2,;                  // Decimal
               STR0089,;			// Titulo  //"Acumulado"
               STR0089,;         	// Titulo SPA
               STR0089,;           	// Titulo ENG
               STR0090,;			// Descricao  //"Valor Acumulado"
               STR0090,;         	// Descricao SPA
               STR0090,;           	// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0175}) //HELP     //"Indica o Valor Acumuladodo."                  

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_VALPAR")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_VALPAR" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_VALPAR" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_VALPAR",;       // Campo
               "N",;                // Tipo
               9,;					// Tamanho
               2,;                  // Decimal
               STR0091,;			// Titulo  //"Vlr Parcela"
               STR0091,;         	// Titulo SPA
               STR0091,;          	// Titulo ENG
               STR0092,;			// Descricao  //"Valor da Parcela"
               STR0092,;         	// Descricao SPA
               STR0092,;           	// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0176}) //HELP     //"Indica o Valor da Parcela."              
 
 SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_PREFIX")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_PREFIX" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_PREFIX" + CHR(13) + CHR(10) 
EndIf    
	aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_PREFIX",;      	// Campo
               "C",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               STR0093,;	   		// Titulo  //"Prefixo"
               STR0093,;        	// Titulo SPA
               STR0093,;        	// Titulo ENG
               STR0093,;			// Descricao
               STR0093,;        	// Descricao SPA
               STR0093,;        	// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0177}) //HELP     //"Indica o Prefixo do Titulo."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_NUM")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_NUM" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_NUM" + CHR(13) + CHR(10) 
EndIf    
	aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_NUM",;      	// Campo
               "C",;                // Tipo
               9,;                 // Tamanho
               0,;                  // Decimal
               STR0094,;	   		// Titulo  //"Número"
               STR0094,;         	// Titulo SPA
               STR0094,;           	// Titulo ENG
               STR0094,;			// Descricao
               STR0094,;         	// Descricao SPA
               STR0094,;           	// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "018",;              // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0178}) //HELP     //"Indica o Numero do Titulo."
               
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_PARCEL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_PARCEL" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_PARCEL" + CHR(13) + CHR(10) 
EndIf    
	aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_PARCEL",;      	// Campo
               "C",;                // Tipo
               01,;                 // Tamanho
               0,;                  // Decimal
               STR0095,;	   		// Titulo  //"Parcela"
               STR0095,;         	// Titulo SPA
               STR0095,;           	// Titulo ENG
               STR0095,;			// Descricao
               STR0095,;         	// Descricao SPA
               STR0095,;           	// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "011",;              // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0179}) //HELP     //"Indica a Quandidade de Parcelas do Titulo."
               
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_TIPO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_TIPO" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_TIPO" + CHR(13) + CHR(10) 
EndIf    
	aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_TIPO",;      	// Campo
               "C",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               STR0096,;	   	  	// Titulo  //"Tipo"
               STR0096,;         	// Titulo SPA
               STR0096,;           	// Titulo ENG
               STR0096,;		   	// Descricao
               STR0096,;         	// Descricao SPA
               STR0096,;           	// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0180}) //HELP     //"Indica o Tipo do Titulo."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_VALOR")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_VALOR"+ CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_VALOR" + CHR(13) + CHR(10) 
EndIf    
	aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_VALOR",;       	// Campo
               "N",;                // Tipo
               09,;                 // Tamanho
               2,;                  // Decimal
               STR0097,;	   		// Titulo  //"Vlr. Propor."
               STR0097,;         	// Titulo SPA
               STR0097,;           	// Titulo ENG
               STR0098,;			// Descricao  //"Valor proporcional a cada usuário."
               STR0098,;         	// Descricao SPA
               STR0098,;           	// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0181}) //HELP     //"Indica o Valor proporcional a cada usuário."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_STATUS")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_STATUS" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_STATUS" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_STATUS",;       // Campo
               "C",;                // Tipo
               1,;					// Tamanho
               0,;                  // Decimal
               STR0099,;			// Titulo   //"Status"
               STR0099,;         	// Titulo SPA
               STR0099,;         	// Titulo ENG
               STR0099,;			// Descricao
               STR0099,;         	// Descricao SPA
               STR0099,;         	// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "1=Saída;2=Entrada",;// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0182}) //HELP     //"Indica o Status."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B78_VLRTSA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B78_VLRTSA" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B78_VLRTSA" + CHR(13) + CHR(10) 
EndIf    
	aAdd(aSX3,{ "B78",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B78_VLRTSA",;     	// Campo
               "N",;                // Tipo
               9,;                  // Tamanho
               2,;                  // Decimal
               STR0100,; 			// Titulo  //"Vlr. Trans."
               STR0100,;         	// Titulo SPA
               STR0100,;           	// Titulo ENG
               STR0101,;			// Descricao  //"Valor Transferido"
               STR0101,;         	// Descricao SPA
               STR0101,;         	// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0183}) //HELP   //"Indica o Valor Transferido."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B79..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("B79"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B79"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B79_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B79_FILIAL" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B79_FILIAL" + CHR(13) + CHR(10) 
EndIf    
	aAdd(aSX3,{ "B79",;  			// Arquivo
              cOrdem,;            	// Ordem
              "B79_FILIAL",;       	// Campo
              "C",;                	// Tipo
              FWSIZEFILIAL(),;		// Tamanho
              0,;                  	// Decimal
              STR0049,;				// Titulo  //"Filial"
              STR0049,;				// Titulo SPA
              STR0049,;           	// Titulo ENG
              STR0050,;   			// Descricao
              STR0050,;         	// Descricao SPA
              STR0050,;           	// Descricao ENG
              "",;					// Picture
              "",;                 	// Valid
              "€€€€€€€€€€€€€€€",; 	//X3_USADO
		      '',; 					//X3_RELACAO
		      '',; 					//X3_F3
		      cFilNiv,; 			//X3_NIVEL
		      "şA",; 				//X3_RESERV
		      '',; 			   		//X3_CHECK
		      '',; 			  		//X3_TRIGGER
		      'S',; 		   		//X3_PROPRI
		      'N',;			  		//X3_BROWSE
		      '',; 			  		//X3_VISUAL
		      '',; 			  		//X3_CONTEXT
		      '',; 			  		//X3_OBRIGAT
		      '',; 			  		//X3_VLDUSER
		      '',; 			  		//X3_CBOX
		      '',; 			  		//X3_CBOXSPA
		      '',; 			  		//X3_CBOXENG
		      '',; 			  		//X3_PICTVAR
		      '',; 			  		//X3_WHEN
		      '',; 			  		//X3_INIBRW
		      '033',; 		  		//X3_GRPSXG
		      '',; 			  		//X3_FOLDER
		      ' ',; 		  		//X3_PYME
		      '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0150}) //HELP     //"Indica o Codigo da Filial do Sistema."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B79_CODIGO"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B79_CODIGO" + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B79_CODIGO" + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B79",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B79_CODIGO",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               STR0102,;			// Titulo  //"Codigo"
               STR0102,;         	// Titulo SPA
               STR0102,;         	// Titulo ENG
               STR0102,;   			// Descricao
               STR0102,;         	// Descricao SPA
               STR0102,;         	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               'GetSx8Num("B79","B79_CODIGO")',;// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0184}) //HELP     //"Indica o Codigo do Parcelamento."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B79_CODINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B79_CODINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B79_CODINT" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B79",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B79_CODINT",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0051,;			// Titulo  //Operadora
               STR0051,;         	// Titulo SPA
               STR0051,;          	// Titulo ENG
               STR0051,;   	   		// Descricao
               STR0051,;         	// Descricao SPA
               STR0051,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;					// Relacao
               "B89PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0151}) //HELP     //"Indica o Codigo da Operadora de Saude."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B79_EMPINI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B79_EMPINI" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B79_EMPINI" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B79",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B79_EMPINI",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0208,;   			// Titulo  /"Cod. Empresa"
               STR0208,;       		// Titulo SPA
               STR0208,;       		// Titulo ENG
               STR0209,;			// Descricao  //"Codigo Empresa"
               STR0209,; 			// Descricao SPA
               STR0209,;		 	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;					// Relacao
               "B7APLS" ,;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0152}) //HELP     //"Indica o Codigo do Grupo Empresa."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B79_EMPFIM")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B79_EMPFIM" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B79_EMPFIM" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B79",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B79_EMPFIM",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0210,;   			// Titulo  /"Cod. Empresa"
               STR0210,;       		// Titulo SPA
               STR0210,;       		// Titulo ENG
               STR0211,;			// Descricao  //"Codigo Empresa"
               STR0211,; 			// Descricao SPA
               STR0211,;		 	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;					// Relacao
               "B7APLS" ,;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0152}) //HELP     //"Indica o Codigo do Grupo Empresa."
              
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B79_MATRIC")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B79_MATRIC" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B79_MATRIC" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B79",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B79_MATRIC",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               STR0070,;	   		// Titulo  //"Matríula"
               STR0070,;       		// Titulo SPA
               STR0070,;       		// Titulo ENG
               STR0070,; 	   		// Descricao
               STR0070,;       		// Descricao SPA
               STR0070,;       		// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;					// Relacao
               "MATPAR",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0239}) //HELP     //"Indica o Código da Matricula do Usuario."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B79_MESBAS")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B79_MESBAS" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B79_MESBAS" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B79",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B79_MESBAS",;       // Campo
               "C",;                // Tipo
               2,;					// Tamanho
               0,;                  // Decimal
               STR0064,;			// Titulo  //"Mes Base"
               STR0064,;         	// Titulo SPA
               STR0064,;         	// Titulo ENG
               STR0064,;   	  		// Descricao
               STR0064,;         	// Descricao SPA
               STR0064,;           	// Descricao ENG
               "@99",;				// Picture
               "",;					// Valid
               cFilUsa,;            // Usado
               "",;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0159}) //HELP     //"Indica  o Mes Base."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B79_ANOBAS")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B79_ANOBAS" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B79_ANOBAS" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B79",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B79_ANOBAS",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0065,;			// Titulo  //"Ano Base"
               STR0065,;       		// Titulo SPA
               STR0065,;       		// Titulo ENG
               STR0065,;   	  		// Descricao
               STR0065,;       		// Descricao SPA
               STR0065,;       		// Descricao ENG
               "@9999",;			// Picture
               "",;					// Valid
               cFilUsa,;            // Usado
               "",;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0160}) //HELP     //"Indica o Ano Base."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B80..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("B80"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B80"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B80_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B80_FILIAL" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B80_FILIAL" + CHR(13) + CHR(10) 
EndIf    
	aAdd(aSX3,{ "B80",;  			// Arquivo
              cOrdem,;				// Ordem
              "B80_FILIAL",;		// Campo
              "C",;					// Tipo
              FWSIZEFILIAL(),;		// Tamanho
              0,;                  	// Decimal
              STR0049,;				// Titulo  //"Filial"
              STR0049,;				// Titulo SPA
              STR0049,;           	// Titulo ENG
              STR0050,;   			// Descricao
              STR0050,;         	// Descricao SPA
              STR0050,;           	// Descricao ENG
              "",;					// Picture
              "",;                 	// Valid
              "€€€€€€€€€€€€€€€",; 	//X3_USADO
		      '',; 					//X3_RELACAO
		      '',; 					//X3_F3
		      cFilNiv,; 			//X3_NIVEL
		      "şA",; 				//X3_RESERV
		      '',; 			   		//X3_CHECK
		      '',; 			  		//X3_TRIGGER
		      'S',; 		   		//X3_PROPRI
		      'N',;			  		//X3_BROWSE
		      '',; 			  		//X3_VISUAL
		      '',; 			  		//X3_CONTEXT
		      '',; 			  		//X3_OBRIGAT
		      '',; 			  		//X3_VLDUSER
		      '',; 			  		//X3_CBOX
		      '',; 			  		//X3_CBOXSPA
		      '',; 			  		//X3_CBOXENG
		      '',; 			  		//X3_PICTVAR
		      '',; 			  		//X3_WHEN
		      '',; 			  		//X3_INIBRW
		      '033',; 		  		//X3_GRPSXG
		      '',; 			  		//X3_FOLDER
		      ' ',; 		  		//X3_PYME
		      '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0150}) //HELP     //"Indica o Codigo da Filial do Sistema."


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B80_CODIGO"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B80_CODIGO" + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B80_CODIGO" + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B80",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B80_CODIGO",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               STR0102 ,;			// Titulo  //"Codigo"
               STR0102,;       		// Titulo SPA
               STR0102,;       		// Titulo ENG
               STR0102,;   	  		// Descricao
               STR0102,;      		// Descricao SPA
               STR0102,;       		// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               "",;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0184}) //HELP     //"Indica o Codigo do Parcelamento."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B80_CODINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B80_CODINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B80_CODINT" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B80",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B80_CODINT",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0051,;	   		// Titulo  //Operadora
               STR0051,;         	// Titulo SPA
               STR0051,;           	// Titulo ENG
               STR0051,;   	   		// Descricao
               STR0051,;         	// Descricao SPA
               STR0051,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0151}) //HELP     //"Indica o Codigo da Operadora de Saude."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B80_CODEMP")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B80_CODEMP" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B80_CODEMP" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B80",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B80_CODEMP",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0052,;			// Titulo  //"Cod. Empresa"
               STR0052,;      	  	// Titulo SPA
               STR0052,;          	// Titulo ENG
               STR0053,;  		 	// Descricao  //"Codigo Empresa"
               STR0053,;         	// Descricao SPA
               STR0053,;         	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0152}) //HELP     //"Indica o Codigo do Grupo Empresa."
              
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B80_MATRIC")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B80_MATRIC" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B80_MATRIC" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B80",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B80_MATRIC",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               STR0070,;	   		// Titulo  //"Matríula"
               STR0070,;       		// Titulo SPA
               STR0070,;       		// Titulo ENG
               STR0070,; 	   		// Descricao
               STR0070,;       		// Descricao SPA
               STR0070,;       		// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0239}) //HELP     //"Indica o Código da Matricula do Usuario."
 
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B80_TIPREG")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B80_TIPREG" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B80_TIPREG" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B80",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B80_TIPREG",;       // Campo
               "C",;                // Tipo
               2,;					// Tamanho
               0,;                  // Decimal
               STR0077,;			// Titulo  //"Tipo Registro"
               STR0077,;        	// Titulo SPA
               STR0077,;           	// Titulo ENG
               STR0077,;   			// Descricao
               STR0077,;         	// Descricao SPA
               STR0077,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0240}) //HELP     //"Indica o Tipo de Registro."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B80_VALCOP")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B80_VALCOP" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B80_VALCOP" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B80",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B80_VALCOP",;       // Campo
               "N",;                // Tipo
               9,;					// Tamanho
               2,;                  // Decimal
               STR0079,;			// Titulo  //"Co-participação"
               STR0079,;        	// Titulo SPA
               STR0079,;        	// Titulo ENG
               STR0080,;			// Descricao  //"Valor Co-participação"
               STR0080,;        	// Descricao SPA
               STR0080,;        	// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0185}) //HELP     //"Indica o "Valor Co-Participação."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B80_VALCOL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B80_VALCOL" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B80_VALCOL" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B80",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B80_VALCOL",;       // Campo
               "N",;                // Tipo
               9,;					// Tamanho
               2,;                  // Decimal
               STR0103,;			// Titulo  //"Co-Par Líquido"
               STR0103,;       		// Titulo SPA
               STR0103,;       		// Titulo ENG
               STR0104,;			// Descricao  //"Valor Co-Participação Líquido"
               STR0104,;       		// Descricao SPA
               STR0104,;       		// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0186}) //HELP     //"Indica o "Valor Co-Participação Líquido."
               
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B80_VALSAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B80_VALSAL" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B80_VALSAL" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B80",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B80_VALSAL",;       // Campo
               "N",;                // Tipo
               9,;					// Tamanho
               2,;                  // Decimal
               STR0083,;			// Titulo  //"Saldo"
               STR0083,;         	// Titulo SPA
               STR0083,;         	// Titulo ENG
               STR0084,;			// Descricao  //"Valor Saldo"
               STR0084,;         	// Descricao SPA
               STR0084,;         	// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;    				// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;	                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0172}) //HELP     //"Indica o Valor Saldo."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B80_DATREA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B80_DATREA" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B80_DATREA" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B80",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B80_DATREA",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               STR0105,;	   		// Titulo  //"Data Reaj."
               STR0105,;        	// Titulo SPA
               STR0105,;        	// Titulo ENG
               STR0106,;   			// Descricao  //"Data do Reajuste"
               STR0106,;        	// Descricao SPA
               STR0106,;        	// Descricao ENG
               "@D",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0187}) //HELP     //"Indica a Data do Reajuste."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B80_MESBAS")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B80_MESBAS" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B80_MESBAS" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B80",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B80_MESBAS",;       // Campo
               "C",;                // Tipo
               2,;					// Tamanho
               0,;                  // Decimal
               STR0064,;			// Titulo  //"Mes Base"
               STR0064,;         	// Titulo SPA
               STR0064,;         	// Titulo ENG
               STR0064,;   	  		// Descricao
               STR0064,;         	// Descricao SPA
               STR0064,;           	// Descricao ENG
               "@99",;				// Picture
               "",;					// Valid
               cFilUsa,;            // Usado
               "",;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		       STR0159}) //HELP     //"Indica  o Mes Base."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B80_ANOBAS")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B80_ANOBAS" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B80_ANOBAS" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B80",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B80_ANOBAS",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0065,;			// Titulo  //"Ano Base"
               STR0065,;       		// Titulo SPA
               STR0065,;       		// Titulo ENG
               STR0065,;   	  		// Descricao
               STR0065,;       		// Descricao SPA
               STR0065,;       		// Descricao ENG
               "@9999",;			// Picture
               "",;					// Valid
               cFilUsa,;            // Usado
               "",;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		       STR0160}) //HELP     //"Indica o Ano Base."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutensao na tabela BK2...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BK2"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BK2"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BK2_DATREA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "BK2_DATREA" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "BK2_DATREA" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BK2",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BK2_DATREA",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               STR0105,;	  		// Titulo  //"Data Reaj."
               STR0105,;         	// Titulo SPA
               STR0105,;         	// Titulo ENG
               STR0106,;   			// Descricao  //"Data do Reajuste"
               STR0106,;         	// Descricao SPA
               STR0106,;         	// Descricao ENG
               "@D",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0187}) //HELP     //"Indica a Data do Reajuste."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BK2_PARCEL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "BK2_PARCEL" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "BK2_PARCEL" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BK2",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BK2_PARCEL",;       // Campo
               "C",;                // Tipo
               01,;                 // Tamanho
               0,;                  // Decimal
               STR0107,;	 		// Titulo  //"Parcelado"
               STR0107,;         	// Titulo SPA
               STR0107,;         	// Titulo ENG
               STR0108,;   			// Descricao  //"Indica se está parcelado"
               STR0108,;         	// Descricao SPA
               STR0108,;         	// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "S=Sim;N=Não",;	    // CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0188}) //HELP     //"Indica se o Valor da Co-Participação esta parcelado."  

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BK2_SALANT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "BK2_SALANT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "BK2_SALANT" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BK2",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BK2_SALANT",;       // Campo
               "N",;                // Tipo
               16,;                 // Tamanho
               2,;                  // Decimal
               STR0212,;   			// Titulo  /"Sal. Ant."
               STR0212,;       		// Titulo SPA
               STR0212,;       		// Titulo ENG
               STR0213,;			// Descricao  //"Saldo Anterior"
               STR0213,; 			// Descricao SPA
               STR0213,;		 	// Descricao ENG
               "@E 9,999,999,999,999.99",;// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		       STR0214}) //HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BK2_LOTPAR")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "BK2_LOTPAR" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "BK2_LOTPAR" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BK2",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BK2_LOTPAR",;       // Campo
               "C",;                // Tipo
               01,;                 // Tamanho
               0,;                  // Decimal
               STR0215,;   			// Titulo  /"Cod. Empresa"
               STR0215,;       		// Titulo SPA
               STR0215,;       		// Titulo ENG
               STR0216,;			// Descricao  //"Codigo Empresa"
               STR0216,; 			// Descricao SPA
               STR0216,;		 	// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "S=Sim;N=Não",;	    // CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0188}) //HELP     //"Indica se o Valor da Co-Participação esta parcelado."		      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutensao na tabela BA3...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BA3"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BA3"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BA3_PACOOK")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "BA3_PACOOK" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "BA3_PACOOK" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BA3",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BA3_PACOOK",;      	// Campo
               "C",;                // Tipo
               01,;                 // Tamanho
               0,;                  // Decimal
               STR0110,;			// Titulo  //"Parcela?"
               STR0110,;        	// Titulo SPA
               STR0110,;        	// Titulo ENG
               STR0111,;			// Descricao  //"Indica se parcela ou não"
               STR0111,;        	// Descricao SPA
               STR0111,;        	// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "0=Sim;1=Não",;		// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;     			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "6",;                // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0189}) //HELP     //"Indica se pode parcelar."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutensao na tabela BA1...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BA1"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BA1"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BA1_PACOOK")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "BA1_PACOOK" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "BA1_PACOOK" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BA1",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BA1_PACOOK",;      	// Campo
               "C",;                // Tipo
               01,;                 // Tamanho
               0,;                  // Decimal
               STR0110,;			// Titulo  //"Parcela?"
               STR0110,;         	// Titulo SPA
               STR0110,;         	// Titulo ENG
               STR0111,;			// Descricao  //"Indica se parcela ou não"
               STR0111,;         	// Descricao SPA
               STR0111,;         	// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "0=Sim;1=Não",;		// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "PL260WENC(1)",;     // When
               "",;                 // IniBrw
               "",;                 // SXG
               "7",;                // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0189}) //HELP     //"Indica se pode parcelar."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BA1_TREGRA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "BA1_TREGRA" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "BA1_TREGRA" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BA1",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BA1_TREGRA",;       // Campo
               "C",;                // Tipo
               01,;                 // Tamanho
               0,;                  // Decimal
               STR0112,;			// Titulo  //Tp. Regra
               STR0112,;        	// Titulo SPA
               STR0112,;        	// Titulo ENG
               STR0113,;   			// Descricao  //"Tipo de Regra"
               STR0113,;        	// Descricao SPA
               STR0113,;        	// Descricao ENG
               "@!",;				// Picture
               "PL260TREG()",;      // Valid
               cFilUsa,;            // Usado
               "''",;               // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "0=Segue regra; 1=Fixa prazo; 2=Fixa Valor",;	// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "PL260WENC(2)",;     // When
               "",;                 // IniBrw
               "",;                 // SXG
               "7",;				// Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0190}) //HELP     //"Indica a Regra que será usada para o calculo do parcelamento."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BA1_MESLIQ")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "BA1_MESLIQ" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "BA1_MESLIQ" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BA1",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BA1_MESLIQ",;       // Campo
               "C",;                // Tipo
               02,;                 // Tamanho
               0,;                  // Decimal
               STR0114,;			// Titulo  //"Mês Liqui."
               STR0114,;         	// Titulo SPA
               STR0114,;         	// Titulo ENG
               STR0115,;			// Descricao  //"Mês de liquidação"
               STR0115,;         	// Descricao SPA
               STR0115,;         	// Descricao ENG
               "@99",;				// Picture
               "M->BA1_MESLIQ $ '01,02,03,04,05,06,07,08,09,10,11,12'",;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;					// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "PL260WENC(3)",;     // When
               "",;                 // IniBrw
               "",;                 // SXG
               "7",;               	// Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0191}) //HELP     //"Indica o Mes de Liquidação."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BA1_ANOLIQ")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "BA1_ANOLIQ" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "BA1_ANOLIQ" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BA1",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BA1_ANOLIQ",;      	// Campo
               "C",;                // Tipo
               04,;                 // Tamanho
               0,;                  // Decimal
               STR0116,;	   		// Titulo  //"Ano Liqui."
               STR0116,;       		// Titulo SPA
               STR0116,;       		// Titulo ENG
               STR0117,;			// Descricao  //"Ano de Liquidação"
               STR0117,;         	// Descricao SPA
               STR0117,;           	// Descricao ENG
               "@9999",;			// Picture
               "Len(M->BA1_ANOLIQ) == 4",;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;					// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "PL260WENC(3)",;     // When
               "",;                 // IniBrw
               "",;                 // SXG
               "7",;               	// Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0192}) //HELP     //"Indica o Ano de Liquidação."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BA1_VLRFIX")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "BA1_VLRFIX" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "BA1_VLRFIX" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BA1",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BA1_VLRFIX",;      	// Campo
               "N",;                // Tipo
               09,;                 // Tamanho
               2,;                  // Decimal
               STR0118,;	  		// Titulo  //"Vlr. Fixo"
               STR0118,;       		// Titulo SPA
               STR0118,;       		// Titulo ENG
               STR0119,;			// Descricao  //"Valor Fixo da Parcela"
               STR0119,;       		// Descricao SPA
               STR0119,;       		// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;					// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "PL260WENC(4)",;     // When
               "",;                 // IniBrw
               "",;                 // SXG
               "7",;               	// Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
		      '',;					// X3_CHKSQL
		      'N',;				// X3_IDXSRV
		      'N',;				// X3_ORTOGRA
		      'N',;				// X3_IDXFLD
		      '',;					//X3_TELA
		      STR0193}) //HELP     //"Indica o Valor Fixo da Parcela."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B81..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("B81"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B81"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf				

SX3->(DbSetOrder(2))    
If ! SX3->(MsSeek("B81_FILIAL"))	
	cTexto += STR0047+ "B81_FILIAL" + CHR(13) + CHR(10)  //'Foi incluído o campo'
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_FILIAL" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_FILIAL" + CHR(13) + CHR(10) //'Foi alterado o campo'
EndIf    
   aAdd(aSX3,{	"B81",; //X3_ARQUIVO
      cOrdem,; 			//X3_ORDEM
      "B81_FILIAL",; 	//X3_CAMPO
      'C',; 			//X3_TIPO
      FWSIZEFILIAL(),; 	//X3_TAMANHO
      0,; 				//X3_DECIMAL
      STR0049,; 		//X3_TITULO //'Filial'
      STR0049,; 		//X3_TITSPA //'Filial'
      STR0049,; 		//X3_TITENG //'Filial'
      STR0050,; 		//X3_DESCRIC //'Filial'
      STR0050,; 		//X3_DESCSPA //'Filial'
      STR0050,; 		//X3_DESCENG //'Filial'
      '',; 				//X3_PICTURE
      '',; 				//X3_VALID
      "€€€€€€€€€€€€€€€",; //X3_USADO
      '',; 				//X3_RELACAO
      '',; 				//X3_F3
      cFilNiv,; 		//X3_NIVEL
      "şA",; 			//X3_RESERV
      '',; 				//X3_CHECK
      '',; 				//X3_TRIGGER
      'S',; 			//X3_PROPRI
      'N',;				//X3_BROWSE
      '',; 				//X3_VISUAL
      '',; 				//X3_CONTEXT
      '',; 				//X3_OBRIGAT
      '',; 				//X3_VLDUSER
      '',; 				//X3_CBOX
      '',; 				//X3_CBOXSPA
      '',; 				//X3_CBOXENG
      '',; 				//X3_PICTVAR
      '',; 				//X3_WHEN
      '',; 				//X3_INIBRW
      '033',; 			//X3_GRPSXG
      '',; 				//X3_FOLDER
      ' ',; 			//X3_PYME
      '',;					// X3_CONDSQL
      '',;					// X3_CHKSQL
      'N',;				// X3_IDXSRV
      'N',;				// X3_ORTOGRA
      'N',;				// X3_IDXFLD
      '',;					//X3_TELA
      STR0150}) //HELP     //"Indica o Codigo da Filial do Sistema."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_CODINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_CODINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_CODINT"+ CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_CODINT",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0051,;			// Titulo  //Operadora
               STR0051,;         	// Titulo SPA
               STR0051,;           	// Titulo ENG
               STR0051,;   			// Descricao
               STR0051,;         	// Descricao SPA
               STR0051,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0151}) //HELP     //"Indica o Codigo da Operadora de Saude."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_CODEMP")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_CODEMP" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_CODEMP" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_CODEMP",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               STR0052,;			// Titulo  //
               STR0052,;         	// Titulo SPA
               STR0052,;           	// Titulo ENG
               STR0053,;   			// Descricao  //
               STR0053,;         	// Descricao SPA
               STR0053,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0152}) //HELP     //"Indica o Código do Grupo Empresa."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_CONEMP")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_CONEMP" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_CONEMP" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_CONEMP",;       // Campo
               "C",;                // Tipo
               12,;					// Tamanho
               0,;                  // Decimal
               STR0054,;			// Titulo  //"Contrato"
               STR0054,;         	// Titulo SPA
               STR0054,;           	// Titulo ENG
               STR0054,;   			// Descricao
               STR0054,;         	// Descricao SPA
               STR0054,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0153}) //HELP     //"Indica o Código do Contrato."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_VERCON")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_VERCON" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_VERCON" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_VERCON",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               STR0055,;	   		// Titulo //"Versão Cont."
               STR0055,;        	// Titulo SPA
               STR0055,;        	// Titulo ENG
               STR0056,; 			// Descricao //"Versão Contrato"
               STR0056,;         	// Descricao SPA
               STR0056,;         	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0154}) //HELP     //"Indica a Versao do Contrato."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_SUBCON")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_SUBCON" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_SUBCON" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_SUBCON",;       // Campo
               "C",;                // Tipo
               9,;					// Tamanho
               0,;                  // Decimal
               STR0057,;	  		// Titulo  //"Subcontrato"
               STR0057,;       		// Titulo SPA
               STR0057,;       		// Titulo ENG
               STR0057,;   			// Descricao  
               STR0057,;       		// Descricao SPA
               STR0057,;       		// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0155}) //HELP     //"Indica o Codigo do SubContrato."


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_VERSUB")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_VERSUB" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_VERSUB" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_VERSUB",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               STR0058,;   			// Titulo  //"Versão Sub."
               STR0058,;         	// Titulo SPA
               STR0058,;           	// Titulo ENG
               STR0059,;			// Descricao  //"Versão Subcontrato"
               STR0059,;         	// Descricao SPA
               STR0059,;           	// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "N",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0156}) //HELP     //"Indica a Versao do SubContrato."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_VERLIM")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_VERLIM" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_VERLIM" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_VERLIM",;       // Campo
               "C",;                // Tipo
               01,;                 // Tamanho
               0,;                  // Decimal
               STR0120,;			// Titulo  //"Ver. Limite"
               STR0120,;        	// Titulo SPA
               STR0120,;           	// Titulo ENG
               STR0121,;			// Descricao  //"Verifica Limite ou não"
               STR0121,;         	// Descricao SPA
               STR0121,;           	// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "0=Sim;1=Não",; 		// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "9",;                // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0194}) //HELP     //"Indica se deve ser verificado o Limite."
		      
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_PACOOK")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_PACOOK" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_PACOOK" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_PACOOK",;       // Campo
               "C",;                // Tipo
               01,;                 // Tamanho
               0,;                  // Decimal
               STR0110,;			// Titulo  //"Parcela?"
               STR0110,;         	// Titulo SPA
               STR0110,;         	// Titulo ENG
               STR0111,;			// Descricao  //"Indica se parcela ou não"
               STR0111,;         	// Descricao SPA
               STR0111,;         	// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "0=Sim;1=Não",; 		// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "9",;                // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0189}) //HELP     //"Indica se pode parcelar."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_VLRMIN")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_VLRMIN" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_VLRMIN" + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_VLRMIN",;       // Campo
               "N",;                // Tipo
               9,;                 // Tamanho
               2,;                  // Decimal
               STR0126,;			// Titulo  //"Vlr. Min"
               STR0126,;        	// Titulo SPA
               STR0126,;        	// Titulo ENG
               STR0127,;	   		// Descricao  //"Valor Mínimo"
               STR0127,;         	// Descricao SPA
               STR0127,;           	// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "9",;                // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0196}) //HELP     //"Indica o Valor Minimo."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_PERMIN")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_PERMIN" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_PERMIN" + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_PERMIN",;       // Campo
               "N",;                // Tipo
               3,;                  // Tamanho
               0,;                  // Decimal
               STR0128,;	  		// Titulo  //"Per. Min."
               STR0128,;       		// Titulo SPA
               STR0128,;       		// Titulo ENG
               STR0129,;			// Descricao  //"Percentual Mínimo"
               STR0129,;       		// Descricao SPA
               STR0129,;       		// Descricao ENG
               "@E 999",;			// Picture
               "M-> B81_PERMIN <= 100",;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "9",;                // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0197}) //HELP     //"Indica o Percentual Mínimo."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_VLRPAR")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_VLRPAR" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_VLRPAR" + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_VLRPAR",;       // Campo
               "N",;                // Tipo
               09,;                 // Tamanho
               2,;                  // Decimal
               STR0091,;			// Titulo  //"Vlr Parcela"
               STR0091,;         	// Titulo SPA
               STR0091,;           	// Titulo ENG
               STR0092,;  			// Descricao  //"Valor da Parcela"
               STR0092,;         	// Descricao SPA
               STR0092,;         	// Descricao ENG
               "@E 999,999.99",;	// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "9",;                // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0196}) //HELP     //"Indica o Valor da Parcela."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_PERPAR")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_PERPAR" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_PERPAR" + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_PERPAR",;       // Campo
               "N",;                // Tipo
               3,;                 // Tamanho
               0,;                  // Decimal
               STR0130,;			// Titulo  //"Per. Parcela"
               STR0130,;         	// Titulo SPA
               STR0130,;         	// Titulo ENG
               STR0131,;   			// Descricao  //"Percentual Mínimo da Parcela"
               STR0131,;         	// Descricao SPA
               STR0131,;        	// Descricao ENG
               "@E 999",;			// Picture
               "M-> B81_PERPAR <= 100",;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "9",;                // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0197}) //HELP     //"Indica o Percentual Mínimo da Parcela."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_QTSMES")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_QTSMES" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_QTSMES" + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_QTSMES",;       // Campo
               "N",;                // Tipo
               3,;                 // Tamanho
               0,;                  // Decimal
               STR0132,;  			// Titulo  //"Qtd. Meses"
               STR0132,;         	// Titulo SPA
               STR0132,;         	// Titulo ENG
               STR0133,;			// Descricao  //"Quantidade de Meses"
               STR0133,;         	// Descricao SPA
               STR0133,;        	// Descricao ENG
               "@E 999",;			// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "9",;                // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0198}) //HELP     //"Indica a Quantidade de Meses para Parcelamento."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_CANCEL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0217 + "B81_CANCEL" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048 + "B81_CANCEL" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_CANCEL",;       // Campo
               "C",;                // Tipo
               01,;                 // Tamanho
               0,;                  // Decimal
               STR0218,;   			// Titulo 
               STR0218,;       		// Titulo SPA
               STR0218,;       		// Titulo ENG
               STR0219,;			// Descricao  
               STR0219,; 			// Descricao SPA
               STR0219,;		 	// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "0=Sim;1=Não",; 		// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "9",;                // Folder
               "S"})                // PYME    

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_MESCAN")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0217 + "B81_MESCAN" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048 + "B81_MESCAN" + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_MESCAN",;       // Campo
               "N",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               STR0220,;   			// Titulo     //  Meses can.
               STR0220,;       		// Titulo SPA
               STR0220,;       		// Titulo ENG
               STR0221,;			// Descricao  // Meses p/ cancelamento
               STR0221,; 			// Descricao SPA
               STR0221,;		 	// Descricao ENG
               "@999",;				// Picture
               "",;					// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "M->B81_CANCEL == '0'",;// When
               "",;                 // IniBrw
               "",;                 // SXG
               "9",;                // Folder
               "S"})                // PYME

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_VIGPA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_VIGPA" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_VIGPA" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_VIGPA",;       	// Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               STR0222,;   			// Titulo     //  "Vig. Ini."
               STR0222,;       		// Titulo SPA
               STR0222,;       		// Titulo ENG
               STR0223,;			// Descricao  //  "Vigência inicial"
               STR0223,; 			// Descricao SPA
               STR0223,;		 	// Descricao ENG
               "@D",;				// Picture
               "PL660WENT()",;      // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "9",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		       STR0224}) //HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B81_VIGFIM")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "B81_VIGFIM" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "B81_VIGFIM" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B81",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B81_VIGFIM",;      	// Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               STR0225,;   			// Titulo     //  "Vig. Fin."
               STR0225,;       		// Titulo SPA
               STR0225,;       		// Titulo ENG
               STR0226,;			// Descricao  //  "Vigência final"
               STR0226,; 			// Descricao SPA
               STR0226,;		 	// Descricao ENG
               "@D",;				// Picture
               "PL660WENT()",;      // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "9",;                 // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		       STR0227}) //HELP
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutensao na tabela BDH...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BDH"+"ZZ",.T.))
SX3->(DbSkip(-1))

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BDH_VLCOPA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "BDH_VLCOPA" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "BDH_VLCOPA" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BDH",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BDH_VLCOPA",;       // Campo
               "N",;                // Tipo
               16,;                 // Tamanho
               2,;                  // Decimal
               STR0134,;			// Titulo  //"Vlr Co-Part."
               STR0134,;         	// Titulo SPA
               STR0134,;           	// Titulo ENG
               STR0135,;			// Descricao  //"Valor para Parcelamento"
               STR0135,;         	// Descricao SPA
               STR0135,;           	// Descricao ENG
               "@E 9,999,999,999,999.99",;// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;	                // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0185}) //HELP     //"Indica o Valor da Co-Participação."

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BDH_VLRPAR")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "BDH_VLRPAR" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "BDH_VLRPAR" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BDH",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BDH_VLRPAR",;       // Campo
               "N",;                // Tipo
               17,;                 // Tamanho
               2,;                  // Decimal
               STR0107,;			// Titulo  //"Parcelado"
               STR0107,;        	// Titulo SPA
               STR0107,;        	// Titulo ENG
               STR0109,;			// Descricao  //"Vlr. Co-Part parcelado"
               STR0109,;        	// Descricao SPA
               STR0109,;        	// Descricao ENG
               "@E 99,999,999,999,999.99",;// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;	                // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0199}) //HELP     //"Indica o Valor da Co-Participação Parcelada."  

DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BDH"+"ZZ",.T.))
SX3->(DbSkip(-1))

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BDH_VLBRPA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "BDH_VLBRPA" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "BDH_VLBRPA" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BDH",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BDH_VLBRPA",;       // Campo
               "N",;                // Tipo
               17,;                 // Tamanho
               2,;                  // Decimal
               STR0228,;   			// Titulo     //  "Bruto Co-Part."
               STR0228,;       		// Titulo SPA
               STR0228,;       		// Titulo ENG
               STR0229,;			// Descricao  //  "Valor para Parcelamento bruto"
               STR0229,; 			// Descricao SPA
               STR0229,;		 	// Descricao ENG
               "@E 9,999,999,999,999.99",;// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;	                // Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0185}) //HELP     //"Indica o Valor da Co-Participação."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manutensao na tabela BR8...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BR8"+"ZZ",.T.))
SX3->(DbSkip(-1))

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BR8_PODPAR")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += STR0047+ "BR8_PODPAR" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += STR0048+ "BR8_PODPAR" + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BR8",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BR8_PODPAR",;       // Campo
               "C",;                // Tipo
               01,;                 // Tamanho
               0,;                  // Decimal
               STR0110,;			// Titulo  //"Parcela?"
               STR0110,;         	// Titulo SPA
               STR0110,;         	// Titulo ENG
               STR0111,;			// Descricao  //"Indica se parcela ou não"
               STR0111,;         	// Descricao SPA
               STR0111,;         	// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "0=Sim;1=Não",; 		// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                	// Folder
               "S",; 				//X3_PYME
               '',;					// X3_CONDSQL
			      '',;					// X3_CHKSQL
			      'N',;				// X3_IDXSRV
			      'N',;				// X3_ORTOGRA
			      'N',;				// X3_IDXFLD
			      '',;					//X3_TELA
		      STR0189}) //HELP     //"Indica se pode parcelar."
               
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B77"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf				

//Atualiza tabela BQC
SX3->(DbSetOrder(2))
If  SX3->(MsSeek("BQC_VERLIM")) 
	SX3->(RecLock("SX3",.F.))
		SX3->(DbDelete())
	SX3->(MsUnLock())
   	cTexto += 'Foi excluido o campo "BQC_VERLIM"' + CHR(13) + CHR(10) 
EndIf

If  SX3->(MsSeek("BQC_PACOOK")) 
	SX3->(RecLock("SX3",.F.))
		SX3->(DbDelete())
	SX3->(MsUnLock())
   	cTexto += 'Foi excluido o campo "BQC_PACOOK"' + CHR(13) + CHR(10) 
EndIf

If  SX3->(MsSeek("BQC_LIQUID")) 
	SX3->(RecLock("SX3",.F.))
		SX3->(DbDelete())
	SX3->(MsUnLock())
   	cTexto += 'Foi excluido o campo "BQC_LIQUID"' + CHR(13) + CHR(10) 
EndIf

If  SX3->(MsSeek("BQC_MESLIQ")) 
	SX3->(RecLock("SX3",.F.))
		SX3->(DbDelete())
	SX3->(MsUnLock())
   	cTexto += 'Foi excluido o campo "BQC_MESLIQ"' + CHR(13) + CHR(10) 
EndIf

If  SX3->(MsSeek("BQC_VLRMIN")) 
	SX3->(RecLock("SX3",.F.))
		SX3->(DbDelete())
	SX3->(MsUnLock())
   	cTexto += 'Foi excluido o campo "BQC_VLRMIN"' + CHR(13) + CHR(10) 
EndIf

If  SX3->(MsSeek("BQC_PERMIN")) 
	SX3->(RecLock("SX3",.F.))
		SX3->(DbDelete())
	SX3->(MsUnLock())
   	cTexto += 'Foi excluido o campo "BQC_PERMIN"' + CHR(13) + CHR(10) 
EndIf

If  SX3->(MsSeek("BQC_VLRPAR")) 
	SX3->(RecLock("SX3",.F.))
		SX3->(DbDelete())
	SX3->(MsUnLock())
   	cTexto += 'Foi excluido o campo "BQC_VLRPAR"' + CHR(13) + CHR(10) 
EndIf

If  SX3->(MsSeek("BQC_PERPAR")) 
	SX3->(RecLock("SX3",.F.))
		SX3->(DbDelete())
	SX3->(MsUnLock())
   	cTexto += 'Foi excluido o campo "BQC_PERPAR"' + CHR(13) + CHR(10) 
EndIf

If  SX3->(MsSeek("BQC_QTSMES")) 
	SX3->(RecLock("SX3",.F.))
		SX3->(DbDelete())
	SX3->(MsUnLock())
   	cTexto += 'Foi excluido o campo "BQC_QTSMES"' + CHR(13) + CHR(10) 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX3                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua( Len(aSX3) )

dBSelectArea("SX3")
SX3->( DbSetOrder(2) )

cCampo := ""

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		
		lFound := SX3->( MsSeek( aSX3[i,3] ) )
		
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
		
		cCampo += aSX3[i,3]+CHR(13)+CHR(10)
		For j:=1 To Len(aSX3[i])
		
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
				
				PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
										{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
										{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)
			Endif
		Next j
		
		dbCommit()
		MsUnLock()
		IncProc(STR0230)/*"Atualizando Dicionário de Dados..."*/
	EndIf
next i

If lSX3                                                       
	cTexto := STR0231 + CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) /*"Foram alteradas as estruturas das seguintes tabelas : "*/
	cTexto += STR0232 + CHR(13)+CHR(10)+cCampo /*"Sendo criados/alterados os seguintes campos: "*/
EndIf

Return(cTexto)			
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Diogo Ximenes         ³ Data ³ 25/11/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function  UpdEmp(aRecnoSM0,lOpen) 
		
Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := STR0039  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil                                
Local bCode := {||oDlg:End(),Processa({|lEnd| PLSProc(@lEnd,aRecnoSM0,lOpen)},STR0136,STR0137,.F.)} //"Processando","Aguarde, processando preparação dos arquivos"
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
   		Aviso( cTitulo, STR0138, {STR0139} ) //"Nao existe bancos a consultar" ###"Ok"
	   	Return
	Endif

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
   
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	   " ",STR0140,STR0141, STR0102,STR0142,STR0143,STR0049,STR0141,STR0144 ;  //"Grupo Emp"###"Descricao"###"Codigo"###"Empresa"###"Unidade"###"Filial"###"Descricao"###"Recno"
	   SIZE 430,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())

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
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0145 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
    	     ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
 
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif 

Return
                            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
LOCAL lOpen 	:= .F. 
LOCAL nLoop 	:= 0       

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
	Aviso( STR0146, STR0147, { STR0139 }, 2 )  //"Atenção !"###"Não foi possível a abertura da tabela de empresas de forma exclusiva !"###"Ok"
EndIf            

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXB ³ Autor ³ Daher					³ Data ³ 23/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao das consultas SXB	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ BOPS 110851                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

	aAdd(aSXB,{	"MATPAR",; 		//XB_ALIAS
	      '1',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      'DB',; 				//XB_COLUNA
	      STR0200,; 			//XB_DESCRI //  "Matricula Usuario"
	      STR0200,; 			//XB_DESCSPA 
	      STR0200,; 			//XB_DESCENG 
	      'BA1',; 				//XB_CONTEM
	      ''}) 					//XB_WCONTEM
	
	aAdd(aSXB,{	"MATPAR",; 		//XB_ALIAS
	      '2',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '01',; 				//XB_COLUNA
	      STR0233,; //XB_DESCRI //"Operadora + Cod. Emp"
	      STR0233,; //XB_DESCSPA //"Operadora + Cod. Emp"
	      STR0233,; //XB_DESCENG //"Operadora + Cod. Emp"
	      '',; 					//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"MATPAR",; 		//XB_ALIAS
	      '4',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '01',; 				//XB_COLUNA
	      STR0049,;				//XB_DESCRI //"Filial"
	      STR0049,; 			//XB_DESCSPA 
	      STR0049,; 			//XB_DESCENG 
	      'BA1_FILIAL',; 		//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"MATPAR",; 		//XB_ALIAS
	      '4',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '02',; 				//XB_COLUNA
	      STR0201,; 			//XB_DESCRI //"Matricula"
	      STR0201,; 			//XB_DESCSPA 
	      STR0201,; 			//XB_DESCENG 
	      'BA1_MATRIC',; 		//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"MATPAR",; 		//XB_ALIAS
	      '4',; 				//XB_TIPO
	      '01',;				//XB_SEQ
	      '03',; 				//XB_COLUNA
	      STR0202,; 			//XB_DESCRI //"Nome Usuario"
	      STR0202,; 			//XB_DESCSPA //"Nome Usuario"
	      STR0202,; 			//XB_DESCENG //"Nome Usuario"
	      'BA1_NOMUSR',;		//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"MATPAR",; 		//XB_ALIAS
	      '5',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '',; 					//XB_COLUNA
	      "",; 					//XB_DESCRI //'Descricao'
	      "",; 					//XB_DESCSPA //'Descricao'
	      "",; 					//XB_DESCENG //'Descricao'
	      'BA1->BA1_MATRIC',; 	//XB_CONTEM
	      ''}) //XB_WCONTEM   
	      
	      
//MATPAR2
aAdd(aSXB,{	"MATPAR2",; 		//XB_ALIAS
	      '1',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      'DB',; 				//XB_COLUNA
	      STR0200,; 			//XB_DESCRI //  "Matricula Usuario"
	      STR0200,; 			//XB_DESCSPA 
	      STR0200,; 			//XB_DESCENG 
	      'BA1',; 				//XB_CONTEM
	      ''}) 					//XB_WCONTEM
	
	aAdd(aSXB,{	"MATPAR2",; 		//XB_ALIAS
	      '2',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '01',; 				//XB_COLUNA
	      STR0233,; //XB_DESCRI //"Operadora + Cod. Emp"
	      STR0233,; //XB_DESCSPA //"Operadora + Cod. Emp"
	      STR0233,; //XB_DESCENG //"Operadora + Cod. Emp"
	      '',; 					//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"MATPAR2",; 		//XB_ALIAS
	      '4',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '01',; 				//XB_COLUNA
	      STR0049,;				//XB_DESCRI //"Filial"
	      STR0049,; 			//XB_DESCSPA 
	      STR0049,; 			//XB_DESCENG 
	      'BA1_FILIAL',; 		//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"MATPAR2",; 		//XB_ALIAS
	      '4',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '02',; 				//XB_COLUNA
	      STR0201,; 			//XB_DESCRI //"Matricula"
	      STR0201,; 			//XB_DESCSPA 
	      STR0201,; 			//XB_DESCENG 
	      'BA1_MATRIC',; 		//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"MATPAR2",; 		//XB_ALIAS
	      '4',; 				//XB_TIPO
	      '01',;				//XB_SEQ
	      '03',; 				//XB_COLUNA
	      STR0202,; 			//XB_DESCRI //"Nome Usuario"
	      STR0202,; 			//XB_DESCSPA //"Nome Usuario"
	      STR0202,; 			//XB_DESCENG //"Nome Usuario"
	      'BA1_NOMUSR',;		//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"MATPAR2",; 		//XB_ALIAS
	      '5',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '',; 					//XB_COLUNA
	      "",; 					//XB_DESCRI //'Descricao'
	      "",; 					//XB_DESCSPA //'Descricao'
	      "",; 					//XB_DESCENG //'Descricao'
	      'BA1->BA1_MATRIC',; 	//XB_CONTEM
	      ''}) //XB_WCONTEM   
	      
	 aAdd(aSXB,{	"MATPAR2",; 		//XB_ALIAS
	      '6',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '',; 					//XB_COLUNA
	      "",; 					//XB_DESCRI //'Descricao'
	      "",; 					//XB_DESCSPA //'Descricao'
	      "",; 					//XB_DESCENG //'Descricao'
	      'BA1->BA1_CODINT == PLSINTPAD() .And. BA1->BA1_CODEMP >= MV_PAR02 .And. BA1->BA1_CODEMP <= MV_PAR03',; 	//XB_CONTEM
	      ''}) //XB_WCONTEM  	      

//CONPAR
   aAdd(aSXB,{	"CONPAR",; 		//XB_ALIAS
	      '1',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      'DB',; 				//XB_COLUNA
	      STR0054,; 			//XB_DESCRI //"Contrato"
	      STR0054,; 			//XB_DESCSPA //"Contrato"
	      STR0054,; 			//XB_DESCENG //"Contrato"
	      'BT5',; 				//XB_CONTEM
	      ''}) 					//XB_WCONTEM
	      
	      aAdd(aSXB,{"CONPAR",; //XB_ALIAS
	      '2',; 				//XB_TIPO
	      '01',;				//XB_SEQ
	      '01',; 				//XB_COLUNA
	      STR0234,; //XB_DESCRI //'Operadora + Codigo'
	      STR0234,; //XB_DESCSPA //'Operadora + Codigo'
	      STR0234,; //XB_DESCENG //'Operadora + Codigo'
	      '',; 					//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"CONPAR",; 		//XB_ALIAS
	      '4',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '01',; 				//XB_COLUNA
	      STR0049,;				//XB_DESCRI //"Filial"
	      STR0049,; 			//XB_DESCSPA 
	      STR0049,; 			//XB_DESCENG 
	      'BT5_FILIAL',; 		//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"CONPAR",; 		//XB_ALIAS
	      '4',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '02',; 				//XB_COLUNA
	      STR0051,; 	 		//XB_DESCRI //'Operadora'
	      STR0051,; 			//XB_DESCSPA //'Operadora'
	      STR0051,; 			//XB_DESCENG //'Operadora'
	      'BT5_CODINT',; 		//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"CONPAR",; 		//XB_ALIAS
	      '4',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '03',; 				//XB_COLUNA
	      STR0102,; 			//XB_DESCRI //'Codigo'
	      STR0102,; 			//XB_DESCSPA //'Codigo'
	      STR0102,; 			//XB_DESCENG //'Codigo'
	      'BT5_CODIGO',; 		//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"CONPAR",; 		//XB_ALIAS
	      '4',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '04',; 				//XB_COLUNA
	      STR0203,;			 	//XB_DESCRI //"Num.Contrato"
	      STR0203,; 			//XB_DESCSPA //"Num.Contrato"
	      STR0203,; 			//XB_DESCENG //"Num.Contrato"
	      'BT5_NUMCON',; 		//XB_CONTEM
	      ''}) 					//XB_WCONTEM
	      
	aAdd(aSXB,{	"CONPAR",; 		//XB_ALIAS
		      '4',; 			//XB_TIPO
		      '01',; 			//XB_SEQ
		      '05',; 			//XB_COLUNA
		      STR0204,; 		//XB_DESCRI //"Versao"
		      STR0204,; 		//XB_DESCSPA //"Versao"
		      STR0204,; 		//XB_DESCENG //"Versao"
		      'BT5_VERSAO',; 	//XB_CONTEM
		      ''}) 				//XB_WCONTEM	     

	aAdd(aSXB,{	"CONPAR",; 		//XB_ALIAS
		      '5',; 			//XB_TIPO
		      '01',; 			//XB_SEQ
		      '',; 				//XB_COLUNA
		      "",; 				//XB_DESCRI //'Descricao'
		      "",; 				//XB_DESCSPA //'Descricao'
		      "",; 				//XB_DESCENG //'Descricao'
		      'BT5->BT5_NUMCON',; //XB_CONTEM
		      ''}) 				//XB_WCONTEM	      
		      
   	aAdd(aSXB,{	"CONPAR",; 		//XB_ALIAS
		      '5',; 			//XB_TIPO
		      '02',; 			//XB_SEQ
		      '',; 				//XB_COLUNA
		      "",; 				//XB_DESCRI //'Descricao'
		      "",; 				//XB_DESCSPA //'Descricao'
		      "",; 				//XB_DESCENG //'Descricao'
		      'BT5->BT5_VERSAO',; //XB_CONTEM
		      ''}) 				//XB_WCONTEM	
	      
   	aAdd(aSXB,{	"SUBPAR",; 		//XB_ALIAS
	      '1',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      'DB',; 				//XB_COLUNA
	      STR0057,;	 			//XB_DESCRI //"SubContrato"
	      STR0057,; 			//XB_DESCSPA //"SubContrato"
	      STR0057,;	 			//XB_DESCENG //"SubContrato"
	      'BQC',; 				//XB_CONTEM
	      ''}) 					//XB_WCONTEM
	
	aAdd(aSXB,{	"SUBPAR",; 		//XB_ALIAS
	      '2',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '01',; 				//XB_COLUNA
	      STR0235,; //XB_DESCRI //"Codigo + Num.contrat"
	      STR0235,; //XB_DESCSPA //"Codigo + Num.contrat"
	      STR0235,; //XB_DESCENG //"Codigo + Num.contrat"
	      '',; 					//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"SUBPAR",; 		//XB_ALIAS
	      '4',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '01',; 				//XB_COLUNA
	      STR0049,;				//XB_DESCRI //"Filial"
	      STR0049,; 			//XB_DESCSPA 
	      STR0049,; 			//XB_DESCENG 
	      'BQC_FILIAL',; 		//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"SUBPAR",; 		//XB_ALIAS
	      '4',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '02',; 				//XB_COLUNA
	      STR0051,; 		//XB_DESCRI //'Operadora'
	      STR0051,; 		//XB_DESCSPA //'Operadora'
	      STR0051,;		 	//XB_DESCENG //'Operadora'
	      'BQC_CODINT',; 		//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"SUBPAR",; 		//XB_ALIAS
	      '4',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '03',; 				//XB_COLUNA
	      STR0102,; 			//XB_DESCRI //'Codigo'
	      STR0102,; 			//XB_DESCSPA //'Codigo'
	      STR0102,; 			//XB_DESCENG //'Codigo'
	      'BQC_CODIGO',; 		//XB_CONTEM
	      ''}) 					//XB_WCONTEM

	aAdd(aSXB,{	"SUBPAR",;		//XB_ALIAS
	      '4',; 				//XB_TIPO
	      '01',; 				//XB_SEQ
	      '04',; 				//XB_COLUNA
	      STR0203,;			 	//XB_DESCRI //"Num.Contrato"
	      STR0203,; 			//XB_DESCSPA //"Num.Contrato"
	      STR0203,; 			//XB_DESCENG //"Num.Contrato"
	      'BQC_NUMCON',; 		//XB_CONTEM
	      ''}) 					//XB_WCONTEM
	      
	aAdd(aSXB,{	"SUBPAR",; 		//XB_ALIAS
		      '4',; 			//XB_TIPO
		      '01',; 			//XB_SEQ
		      '05',; 	   		//XB_COLUNA
		      STR0204,; 		//XB_DESCRI //"Versao"
		      STR0204,; 		//XB_DESCSPA //"Versao"
		      STR0204,; 		//XB_DESCENG //"Versao"
		      'BQC_VERCON',; 	//XB_CONTEM
		      ''}) 				//XB_WCONTEM	     
		      
	aAdd(aSXB,{	"SUBPAR",; 		//XB_ALIAS
		      '4',; 			//XB_TIPO
		      '01',; 			//XB_SEQ
		      '06',; 			//XB_COLUNA
		      STR0057,;			//XB_DESCRI //"SubContrato"
		      STR0057,;			//XB_DESCSPA //"SubContrato"
		      STR0057,;			//XB_DESCENG //"SubContrato"
		      'BQC_SUBCON',; 	//XB_CONTEM
		      ''}) 				//XB_WCONTEM	     
		      
	aAdd(aSXB,{	"SUBPAR",; 		//XB_ALIAS
		      '4',; 			//XB_TIPO
		      '01',; 			//XB_SEQ
		      '07',; 			//XB_COLUNA
		      STR0204,; 		//XB_DESCRI //"Versao"
		      STR0204,; 		//XB_DESCSPA //"Versao"
		      STR0204,; 		//XB_DESCENG //"Versao"
		      'BQC_VERSUB',; 	//XB_CONTEM
		      ''}) 				//XB_WCONTEM	     		      
		      
	aAdd(aSXB,{	"SUBPAR",; 		//XB_ALIAS
		      '5',; 			//XB_TIPO
		      '01',; 			//XB_SEQ
		      '',; 				//XB_COLUNA
		      "",; 				//XB_DESCRI 
		      "",;				//XB_DESCSPA 
		      "",; 				//XB_DESCENG 
		      'BQC->BQC_SUBCON',; //XB_CONTEM
		      ''}) 				//XB_WCONTEM	      
		      
   	aAdd(aSXB,{	"SUBPAR",; 	//XB_ALIAS
		      '5',; 		//XB_TIPO
		      '02',; 		//XB_SEQ
		      '',; 			//XB_COLUNA
		      "",; 			//XB_DESCRI 
		      "",;			//XB_DESCSPA 
		      "",; 			//XB_DESCENG 
		      'BQC->BQC_VERSUB',; //XB_CONTEM
		      ''}) 			//XB_WCONTEM	
		      	      	
ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	
	If !MsSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	Endif
	cTexto += aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]+CHR(13)+CHR(10)                              	
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	IncProc(STR0205) //"Atualizando Consultas Padroes..."
Next i
       
cTexto := STR0206+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10) //"Foram Alteradas/Criadas as seguintes Consultas: "

Return(cTexto)

Return
