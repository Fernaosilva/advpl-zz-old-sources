#include "protheus.ch"

#define NAME_PROC    "Lei 10925 artigo 5"
#define LAST_UPDATED "07/04/2006"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuMP10925³ Autor ³ Edson Maricate        ³ Data ³01/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente para a lei 10925       ³±±
±±³          ³ artigo 5, nova redação do artigo 31 da lei 10833           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Protheus                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AtuMP10925()

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd


#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

OpenSm0()
DbGoTop()

If Aviso("Atualização do Dicionario "+NAME_PROC+" Release " + LAST_UPDATED  ,"Esta rotina tem o objetivo de efetuar a atualizaçao do dicionario de dados de acordo com as necessidades estabelecidas pela "+NAME_PROC+" Release "+LAST_UPDATED+"."+CHR(13)+CHR(10)+"Para maior segurança, é importante realizar um backup completo dos dicionários e base de dados do sistema antes da execução desta rotina. Esta rotina deverá será executada no modo exclusivo.",{"Continuar","Sair"})==1
	lEmpenho	:= .F.
	lAtuMnu		:= .F.

	DEFINE WINDOW oMainWnd FROM 0, 0 TO 1, 1 TITLE "Efetuando Atualizacao do Dicionario"+NAME_PROC

	ACTIVATE WINDOW oMainWnd ICONIZED ON INIT (OpenSm0Excl(),lHistorico 	:= MsgYesNo("Sistema em modo exclusivo - Ok !"+CHR(13)+CHR(10)+"Deseja continuar com a atualizacao do Dicionario "+NAME_PROC+" Release " + LAST_UPDATED + " neste momento ? ", "Atenção"),If(lHistorico,(Processa({|lEnd| UpdProc925(@lEnd)},"Processando Atualizações "+NAME_PROC,"Aguarde, processando preparacao dos arquivos",.F.) , oMainWnd:End()),oMainWnd:End()))
EndIf																		

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Proc      ³ Autor ³Edson Maricate         ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdProc925(lEnd)
Local cTexto   := ''
Local cFile    :=""
Local cMask    := "Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo  := "DM"
Local nRecno   := 0
Local nX       :=0

ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")

dbSelectArea("SM0")
dbGotop()
While !Eof()
	RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	SM0->(dbSkip())
	nRecno := SM0->(Recno())
	SM0->(dbSkip(-1))
	RpcClearEnv()
	OpenSm0Excl()
	SM0->(DbGoTo(nRecno))
EndDo
IncProc("Verificando integridade dos dicionarios....")

dbSelectArea("SM0")
dbGotop()
While !Eof()
		RpcSetType(2)
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME+CHR(13)+CHR(10)

		// atualiza SX1 - perguntes de relatorios
		ProcRegua(9)
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando perguntas de relatorios...")		        
		cTexto += PMSAtuSX1()
		
		// atualiza SX2 - dicionario de arquivos
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando dicionarioa de arquivos...")		        
		cTexto += PMSAtuSX2()
				
		// atualiza SX3 - dicionario de dados
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando dicionario de dados...")		        
		cTexto += PMSAtuSX3()
		
		// atualiza SX5 - parametros
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando tabelas...")
		PMSAtuSX5()
		
		// atualiza SX6 - parametros
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando parametros...")		        
		cTexto += PMSAtuSX6()
		
		// atualiza SX7 - gatilhos
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando gatilhos...")
		PMSAtuSX7()
		
		// atualiza SXA - folder's de cadastro
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando folders de cadastros...")		        
		PMSAtuSXA()
		
		// atualiza SXB - consultas padroes
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando consultas padroes...")		        
		PMSAtuSXB()

		// atualiza SIX - indices
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando arquivos de indices...")		        
		cTexto += PMSAtuSIX()

		ProcRegua(Len(aArqUpd))
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]"+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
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
	
		SM0->(dbSkip())
		nRecno := SM0->(Recno())
		SM0->(dbSkip(-1))
		RpcClearEnv()
		OpenSm0Excl()
		SM0->(DbGoTo(nRecno))
EndDo

dbSelectArea("SM0")
dbGotop()
RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,,, { "AE1" })

cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL 
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.T.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL 


ACTIVATE MSDIALOG oDlg CENTER


Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSIX ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME
Local cTexto := ''
Local lSIX   := .F.
Local lNew   := .F.
Local aSIX   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cAlias := ''

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME"}
Aadd(aSIX,{"SFQ","1","FQ_FILIAL+FQ_ENTORI+FQ_PREFORI+FQ_NUMORI+FQ_PARCORI+FQ_TIPOORI+FQ_CFORI+FQ_LOJAORI","FILIAL+ENTIDADE+PREFIXO+NUMERO+PARCELA+TIPO+CLIENTE+LOJA","FILIAL+ENTIDADE+PREFIXO+NUMERO+PARCELA+TIPO+CLIENTE+LOJA","FILIAL+ENTIDADE+PREFIXO+NUMERO+PARCELA+TIPO+CLIENTE+LOJA","S","",""})
Aadd(aSIX,{"SFQ","2","FQ_FILIAL+FQ_ENTDES+FQ_PREFDES+FQ_NUMDES+FQ_PARCDES+FQ_TIPODES+FQ_CFDES+FQ_LOJADES","FILIAL+ENTIDADE+PREFIXO+NUMERO+PARCELA+TIPO+CLIENTE+LOJA","FILIAL+ENTIDADE+PREFIXO+NUMERO+PARCELA+TIPO+CLIENTE+LOJA","FILIAL+ENTIDADE+PREFIXO+NUMERO+PARCELA+TIPO+CLIENTE+LOJA","S","",""})


ProcRegua(Len(aSIX))

dbSelectArea("SIX")
dbSetOrder(1)

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !dbSeek(aSIX[i,1]+aSIX[i,2])
			lNew:= .T.
		Else
			lNew:= .F.
		EndIf
		
		If lNew.Or.UPPER(Alltrim(aSIX[i,3]))!=UPPER(AllTrim(CHAVE))
			aAdd(aArqUpd,aSIX[i,1])		
			lSIX := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
	
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
				
			RecLock("SIX",lNew)
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
		EndIf
	EndIf
Next i

If lSIX
	cTexto := "Indices atualizados  : " + cAlias + CHR(13) + CHR(10) + cTexto
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSX1 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX1()
//				X1_GRUPO   X1_ORDEM   X1_PERGUNT X1_PERSPA X1_PERENG  X1_VARIAVL X1_TIPO    X1_TAMANHO X1_DECIMAL X1_PRESEL
//				X1_GSC     X1_VALID   X1_VAR01   X1_DEF01  X1_DEFSPA1 X1_DEFENG1 X1_CNT01   X1_VAR02   X1_DEF02  
//				X1_DEFSPA2 X1_DEFENG2 X1_CNT02   X1_VAR03  X1_DEF03   X1_DEFSPA3 X1_DEFENG3 X1_CNT03   X1_VAR04   X1_DEF04
// 				X1_DEFSPA4 X1_DEFENG4 X1_CNT04   X1_VAR05  X1_DEF05   X1_DEFSPA5 X1_DEFENG5 X1_CNT05   X1_F3      X1_GRPSXG X1_PYME
Local aSX1   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX1	 := .F.
Local cTexto := ''

If (cPaisLoc == "BRA")
	aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
				"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;  
				"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
				"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}
Else
	aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
				"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;  
				"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
				"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}
EndIf

ProcRegua(Len(aSX1))

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	If !Empty(aSX1[i][1])
		If !dbSeek(aSX1[i,1]+aSX1[i,2])
			lSX1 := .T.
			RecLock("SX1",.T.)
	   
			For j:=1 To Len(aSX1[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
		EndIf
	EndIf
Next i

If lSX1
	cTexto += "Incluidas novas perguntas no SX1."+CHR(13)+CHR(10)
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSX2 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX2()
//X2_CHAVE X2_PATH X2_ARQUIVOC,X2_NOME,X2_NOMESPAC X2_NOMEENGC X2_DELET X2_MODO X2_TTS X2_ROTINA
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome


If (cPaisLoc == "BRA")
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPAC","X2_NOMEENGC","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA"}
Else
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA"}
EndIf

aAdd(aSX2,{"SFQ","\DADOSADV\","SFQ990","AMARRACAO DE PARCELAS","AMARRACAO DE PARCELAS","AMARRACAO DE PARCELAS",0,"E","N",""})	

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SF1")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo	:= SX2->X2_MODO

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH    := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			SX2->X2_MODO    := cModo
			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next i

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSX3 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX3()
//	X3_ARQUIVO X3_ORDEM   X3_CAMPO   X3_TIPO    X3_TAMANHO X3_DECIMAL X3_TITULO  X3_TITSPA  X3_TITENG
//  X3_DESCRIC X3_DESCSPA X3_DESCENG X3_PICTURE X3_VALID   X3_USADO   X3_RELACAO X3_F3      X3_NIVEL
//  X3_RESERV  X3_CHECK   X3_TRIGGER X3_PROPRI  X3_BROWSE  X3_VISUAL  X3_CONTEXT X3_OBRIGAT X3_VLDUSER
//  X3_CBOX    X3_CBOXSPA X3_CBOXENG X3_PICTVAR X3_WHEN    X3_INIBRW  X3_GRPSXG  X3_FOLDER

Local aSX3   := {}
Local cOrdem
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX3	 := .F.
Local cTexto := ''
Local cAlias := ''
Local nPosSXG := 0
Local nPosTam := 0
Local nTamParc := TamSX3("E2_PARCELA")[1]

aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}
//                                                                   123456789012    123456789012    1234567890123456789012345    1234567890123456789012345    1234567890123456789012345
aAdd(aSX3, {"SE2", "B0", "E2_VRETPIS", "N", 14,  2, "Valor Rt.PIS", "Valor Rt.PIS", "PIS With.Vl.", "Valor retido PIS",          "Valor retenido PIS",        "PIS With.Vl.",             "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","S","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE2", "B1", "E2_VRETCOF", "N", 14,  2, "Valor Rt.COF", "Valor Rt.COF", "COF With.Vl.", "Valor retido Cofins",       "Valor retenido Cofins",     "COFINS With.Vl.",          "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","S","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE2", "B2", "E2_VRETCSL", "N", 14,  2, "Val.Ret.CSLL", "Val.Ret.CSLL", "CSLL With.Vl", "Valor retido CSLL",         "Valor retenido CSLL",       "CSLL With.Vl.",            "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","S","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE2", "B3", "E2_PRETPIS", "C",  1,  0, "Pend.Ret.Pis", "Pend.Ret.Pis", "PIS w/Pnd.V.", "Pend.Ret.Pis",              "Pend.Ret.Pis",              "PIS With.Pend.Vl.",        "","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","S","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE2", "B4", "E2_PRETCOF", "C",  1,  0, "Pend.Ret.Cof", "Pend.Ret.Cof", "COF w/Pnd.V.", "Pend.Ret.COFINS",           "Pend.Ret.COFINS",           "COFINS With.Pend.Vl.",     "","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","S","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE2", "B5", "E2_PRETCSL", "C",  1,  0, "Pend.Rt.CSLL", "Pend.Rt.CSLL", "CSLLw/Pnd.V.", "Pend.Ret.CSLL",             "Pend.Ret.CSLL",             "CSLL With.Pend.Vl.",       "","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","S","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SA1", "G1", "A1_ABATIMP", "C",  1,  0, "Modo Abt.Imp", "Modo Ded.Imp", "Tax Disc.Mde", "Modo de Abat. Imposto    ", "Modo de Deduc. Impuesto",   "Tax Disc.Mode    ",        "","","€€€€€€€€€€€€€€ ","'1'","",0,"","","","","S","A","R","","","1=Calculo do Sistema;2=Efetua Retencao;3=Nao efetua retencao","","","","","","","","S","",""})
aAdd(aSX3, {"SE1", "G3", "E1_SABTPIS", "N", 14,  2, "Saldo Ab.PIS", "Saldo Dd.PIS", "PIS Dsc.Blce", "Saldo Ab.PIS",              "Saldo Deduc.PIS",           "PIS Disc.Balance",         "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"","","","","","V","R","","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE1", "G4", "E1_SABTCOF", "N", 14,  2, "Saldo Ab.COF", "Saldo Dd.COF", "COF Dsc.Blce", "Saldo a abater - Cofins",   "Saldo a deducir - Cofins",  "Blnce to be Disc.-COFINS", "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"","","","","","V","R","","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE1", "G5", "E1_SABTCSL", "N", 14,  2, "Saldo Ab.CSL", "Saldo Dd.CSL", "CSLL Dsc.Blc", "Saldo a abater - CSLL",     "Saldo a deducir - CSLL",    "Blnce to be Disc.-CSLL",   "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"","","","","","V","R","","","","","","","","","","","S","",""})
aAdd(aSX3, {"SFQ", "01", "FQ_FILIAL",  "C",  2,  0, "Filial",       "Sucursal",     "Branch",       "Filial do Sistema",         "Sucursal del Sistema",      "System Branch",            "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","","1","S","",""})
aAdd(aSX3, {"SFQ", "02", "FQ_ENTORI",  "C",  3,  0, "Ent. Orig.",   "Ent. Orig.",   "Src.Infl.",    "Entidade Destino",          "Entidad Destino",           "Trg.Entity",               "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","","1","S","",""})
aAdd(aSX3, {"SFQ", "03", "FQ_PREFORI", "C",  3,  0, "Pref.Orig.",   "Pref.Orig.",   "Src.Pref.",    "Prefixo Original",          "Prefijo Original",          "Src.Prefix",               "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","","1","S","",""})
aAdd(aSX3, {"SFQ", "04", "FQ_NUMORI",  "C",  6,  0, "Num.Orig.",    "Num.Orig.",    "Source Num",   "Numero Original",           "Numero Original",           "Src.Number",               "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","","1","S","",""})
aAdd(aSX3, {"SFQ", "05", "FQ_PARCORI", "C",  nTamParc,  0, "Parc.Orig.",   "Cuota Orig.",  "Src.Install.", "Parcela Original",          "Cuota Original",            "Source Installment",       "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","011","1","S","",""})
aAdd(aSX3, {"SFQ", "06", "FQ_TIPOORI", "C",  3,  0, "Tipo Orig.",   "Tipo Orig.",   "Type of Src.", "Tipo Original",             "Tipo Original",             "Source Type",              "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","","1","S","",""})
aAdd(aSX3, {"SFQ", "07", "FQ_CFORI",   "C",  6,  0, "Cliente",      "Cliente",      "Customer",     "Cliente Original",          "Cliente Original",          "Source Customer",          "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","001","1","S","",""})
aAdd(aSX3, {"SFQ", "08", "FQ_LOJAORI", "C",  2,  0, "Loja",         "Tienda",       "Unit",         "Loja Original",             "Tienda Original",           "Source Unit",              "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","002","1","S","",""})
aAdd(aSX3, {"SFQ", "09", "FQ_SEQORI",  "C",  2,  0, "Seq.Orig.",    "Sec.Orig.",    "Src.Seq.",     "Sequencia Original",        "Secuencia Original",        "Souce Sequence",           "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","","1","S","",""})
aAdd(aSX3, {"SFQ", "10", "FQ_ENTDES",  "C",  3,  2, "Ent. Dest.",   "Ent. Dest.",   "Trg.Infl.",    "Entidade Destino",          "Entidad Destino",           "Target Entity",            "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","","1","S","",""})
aAdd(aSX3, {"SFQ", "11", "FQ_PREFDES", "C",  3,  0, "Pref.Dest.",   "Pref.Dest.",   "Trg.Pref.",    "Prefixo Destino",           "Prefijo Destino",           "Target Prefix",            "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","","1","S","",""})
aAdd(aSX3, {"SFQ", "12", "FQ_NUMDES",  "C",  6,  0, "Num.Dest.",    "Num.Dest.",    "Trg.Num..",    "Numero Destino",            "Numero Destino",            "Target Number",            "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","","1","S","",""})
aAdd(aSX3, {"SFQ", "13", "FQ_PARCDES", "C",  nTamParc,  0, "Parc.Dest.",   "Cuota Dest.",  "Trg.Install.", "Parcela Destino",           "Cuota Destino",             "Target Installment",       "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","011","1","S","",""})
aAdd(aSX3, {"SFQ", "14", "FQ_TIPODES", "C",  3,  0, "Tipo Dest.",   "Tipo Dest.",   "Type of Trg.", "Tipo Destino",              "Tipo Destino",              "Target Type",              "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","","1","S","",""})
aAdd(aSX3, {"SFQ", "15", "FQ_CFDES",   "C",  6,  0, "Cliente",      "Cliente",      "Customer",     "Cliente Destino",           "Cliente Destino",           "Target Customer",          "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","001","1","S","",""})
aAdd(aSX3, {"SFQ", "16", "FQ_LOJADES", "C",  2,  0, "Loja",         "Tienda",       "Unit",         "Loja Destino",              "Tienda Destino",            "Target Unit",              "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","002","1","S","",""})
aAdd(aSX3, {"SFQ", "17", "FQ_FILDES",  "C",  2,  0, "Filial Des",   "Sucursal Des", "Trg.Branch",   "Filial Destino",            "Sucursal Destino",          "Target Branch",            "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","","","","","","","","","","","","1","S","",""})
aAdd(aSX3, {"SE5", "75", "E5_VRETPIS", "N", 14,  2, "Val. Ret.PIS", "Val. Ret.PIS", "PIS With Vl.", "Val. Ret.PIS ",             "Val. Ret.PIS ",             "PIS With.Vl. ",            "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","S","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE5", "76", "E5_VRETCOF", "N", 14,  2, "Val. Ret.COF", "Val. Ret.COF", "COF With Vl.", "Val. Ret.COFINS ",          "Val. Ret.COFINS ",          "COFINS With Vl.",          "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","S","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE5", "77", "E5_VRETCSL", "N", 14,  2, "Val. Ret.CSL", "Val. Ret.CSL", "CSLL w/ Vl.",  "Val. Ret.CSLL ",            "Val. Ret.CSLL ",            "CSLL With.Vl. ",           "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","S","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE5", "78", "E5_PRETPIS", "C",  1,  0, "Pend.Ret.Pis", "Pend.Ret.Pis", "PIS w/Pnd.V.", "Pend.Ret.Pis ",             "Pend.Ret.Pis ",             "PIS With.Pend.Vl.",        "","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","S","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE5", "79", "E5_PRETCOF", "C",  1,  0, "Pend.Ret.Cof", "Pend.Ret.Cof", "COF w/Pnd.V.", "Pend.Ret.COFINS ",          "Pend.Ret.COFINS ",          "COFINS With.Pend.Vl.",     "","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","S","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE5", "80", "E5_PRETCSL", "C",  1,  0, "Pend.Ret.Csl", "Pend.Ret.Csl", "CSLL w/Pnd.V", "Pend.Ret.CSLL ",            "Pend.Ret.CSLL ",            "CSLL With.Pend.Vl.",       "","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","S","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE5", "81", "E5_AGLIMP",  "C",  6,  0, "Agl.Imposto",  "Agr.Impuesto", "Grp.Tax",      "Aglutina Imposto",          "Agrupa Impuesto",           "Group Tax",                "","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE2", "B7", "E2_SEQBX",   "C",  2,  0, "Sequencia",    "Secuencia",    "Sequence",     "Sequencia da Baixa",        "Secuencia da Baja",         "Posting Sequence",         "99","","€€€€€€€€€€€€€€€","","",1,"’À","","","","N","V","","","","","","","","","","","","S","",""})
aAdd(aSX3, {"SFQ", "17", "FQ_SEQDES",  "C",  2,  0, "Seq.Dest.",    "Sec.Dest.",    "Trg.Seq.",     "Sequencia Destino",         "Secuencia Destino",         "Target Sequence",          "@!","","€€€€€€€€€€€€€€€","","",1,"","","","","N","V","","","","","","","","","","","1","S","",""})
aAdd(aSX3, {"SE2", "B8", "E2_BASEPIS", "N", 14,  2, "Base do  PIS", "Base do PIS",  "PIS Basis",    "Base do PIS ref. titulo  ", "Base do PIS ref. titulo ",  "PIS Basis ref.to bill  ",  "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE2", "B9", "E2_BASECOF", "N", 14,  2, "Base COF",     "Base COF",     "COF Basis",    "Base da Cofins ref.titulo", "Base de Cofins ref.titulo", "COFINS Basis ref.to bill", "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE2", "C1", "E2_BASECSL", "N", 14,  2, "Base CSLL",    "Base CSLL",    "CSLL Basis",   "Base da CSLL ref. titulo ", "Base de CSLL ref. titulo",  "CSLL Basis ref. To bill ", "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE1", "G6", "E1_BASEPIS", "N", 14,  2, "Base PIS",     "Base PIS",     "PIS Basis",    "Base do PIS ref. titulo  ", "Base de PIS ref. titulo",   "PIS Basis ref.to bill ",   "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"","","","","N","V","R","","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE1", "G7", "E1_BASECOF", "N", 14,  2, "Base COF",     "Base COF",     "COF Basis",    "Base da Cofins ref titulo", "Base de Cofins ref titulo", "COFINS Basis ref.to bill", "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"","","","","N","V","R","","","","","","","","","","","S","",""})
aAdd(aSX3, {"SE1", "G8", "E1_BASECSL", "N", 14,  2, "Base CSLL",    "Base CSLL",    "CSLL Basis",   "Base da CSLL ref. titulo ", "Base de CSLL ref. titulo ", "CSLL Basis ref.to bill ",  "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"","","","","N","V","R","","","","","","","","","","","S","",""})
aAdd(aSX3, {"SL1", "81", "L1_ABTOPCC", "N", 14,  2, "Vl.Abatim.",   "Vl.Deduccion", "Disc.Vl.",     "Vlr.Abat. PIS/COFINS/CSLL", "Vlr.Deduc.PIS/COFINS/CSLL", "PIS/COFINS/CSLL Disc.Vl.", "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SLQ", "81", "LQ_ABTOPCC", "N", 14,  2, "Vl.Abatim.",   "Vl.Deduccion", "Disc.Vl.",     "Vlr.Abat. PIS/COFINS/CSLL", "Vlr.Deduc.PIS/COFINS/CSLL", "PIS/COFINS/CSLL Disc.Vl.", "@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","V","R"," ","","","","","","","","","","S","",""})
aAdd(aSX3, {"SBI", "43", "BI_REDPIS",	"N",  5,  2, "%Red.PIS",	 "%Red.PIS",	 "%Red.PIS",	 "Perc.Reducäo PIS",		  "Porc.Reducc. PIS",			"PIS Reduction %",			"@E 99.99",			   "","€€€€€€€€€€€€€€€","","",0,"","","","","","",""," ","","","","","","","","","","S","",""}) 
aAdd(aSX3, {"SBI", "44", "BI_REDCOF",	"N",  5,  2, "%Red.COFINS ", "%Red.COFINS ","COFINS R.%",	 "Perc.Reducäo CONFIS",		  "Porc.Reduc.COFINS",			"COFINS Reduction %",		"@E 99.99",			   "","€€€€€€€€€€€€€€€","","",0,"","","","","","",""," ","","","","","","","","","","S","",""}) 
aAdd(aSX3, {"SBI", "45", "BI_PPIS",		"N",  5,  2, "Perc. PIS",	 "Porc. PIS",	 "PIS %",		 "Percentual PIS",			  "Porcentaje PIS",				"PIS Percentage",			"@E 99.99",			   "","€€€€€€€€€€€€€€€","","",0,"","","","","","",""," ","","","","","","","","","","S","",""}) 
aAdd(aSX3, {"SBI", "46", "BI_PCOFINS",	"N",  5,  2, "Perc. COFINS","Porc. COFINS", "COFINS %",		 "Percentual COFINS",		  "Porcentaje COFINS",			"COFFINS Percentage",		"@E 99.99",			   "","€€€€€€€€€€€€€€€","","",0,"","","","","","",""," ","","","","","","","","","","S","",""}) 
aAdd(aSX3, {"SBI", "47", "BI_PCSLL",	"N",  5,  2, "Perc. CSLL", 	 "Porc. CSLL", 	 "CSLL %",	 	 "Percentual CSLL",  		  "Porcentaje CSLL",			"CSLL Percentage",			"@E 99.99",			   "","€€€€€€€€€€€€€€€","","",0,"","","","","","",""," ","","","","","","","","","","S","",""}) 
aAdd(aSX3, {"SBI", "48", "BI_PIS",		"C",  1,  0, "Retem PIS", 	 "Retiene PIS",  "PIS Withh.",	 "Efetua a retencäo-PIS",	  "Efectua la retencion-PIS ",	"Accom. PIS withholding",	"@!",				   "","€€€€€€€€€€€€€€€","","",0,"","","","","","",""," ","","","","","","","","","","S","",""}) 
aAdd(aSX3, {"SBI", "49", "BI_COFINS",	"C",  1,  0, "Retem COF",	 "Retiene COF",  "COF Withh.",	 "Efetua a retencäo-COF",	  "Efectua la retencion-COF ",	"Accom. COF withholding",	"@!",				   "","€€€€€€€€€€€€€€€","","",0,"","","","","","",""," ","","","","","","","","","","S","",""}) 
aAdd(aSX3, {"SBI", "50", "BI_CSLL",		"C",  1,  0, "Retem CSLL",	 "Retiene CSLL", "CSLL Withh.",	 "Efetua a retencäo-CSLL",	  "Efectua la retencion-CSLL",	"Accom. CSLL withholding",	"@!",				   "","€€€€€€€€€€€€€€€","","",0,"","","","","","",""," ","","","","","","","","","","S","",""}) 

// Ajusta tamanhos dos campos que pertencem ao SXG
nPosSXG := Ascan( aEstrut, {|e| Alltrim(e) == "X3_GRPSXG" } )
nPosTam := Ascan( aEstrut, {|e| Alltrim(e) == "X3_TAMANHO"} )
If ( nPosSXG > 0 ) .And. ( nPosTam > 0 )
	dbSelectArea("SXG")
	dbSetOrder(1)
	For i:= 1 To Len(aSX3)
		If !Empty( aSX3[i][nPosSXG] )
			If dbSeek( aSX3[i][nPosSXG] )
				aSX3[i][nPosTam] := SXG->XG_SIZE
			Endif
		Endif
	Next i
Endif

ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])	
			dbSelectArea("SX3")
			dbSetOrder(1)
			dbSeek(aSX3[i,1]+"ZZ",.T.)
			If SX3->X3_ARQUIVO+SX3->X3_ORDEM == aSX3[i,1]+"ZZ"
				cOrdem := "ZZ"
			Else
				dbSkip(-1)
				If SX3->X3_ARQUIVO == aSX3[i,1]
					cOrdem := Soma1(SX3->X3_ORDEM)
				Else
					cOrdem := "01"
				EndIf
			EndIf
			dbSelectArea("SX3")
			dbSetOrder(2)
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])		
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			SX3->X3_ORDEM := cOrdem
			dbCommit()        
			MsUnLock()
			
			cTexto += "Criado " + aSx3[i][1] + " - " + aSx3[i][3] + Chr(13) + Chr(10)
		Else
			cTexto += "O campo "  + aSx3[i][3] + " ja existe em " + aSx3[i][1] + " e nao foi alterado." + Chr(13) + Chr(10)
		EndIf
	EndIf
Next i

//If lSX3
	cTexto := "Tabelas atualizadas : " + cAlias + Chr(13) + Chr(10) + cTexto
//Else
//	cTexto := 'Tabelas atualizadas : '+cAlias+CHR(13)+CHR(10) + cTexto
//EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSX5 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX5()
//  "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"

Local aSX5   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX5	 := .F.
              
If (cPaisLoc == "BRA")
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
Else
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
EndIf

ProcRegua(Len(aSX5))

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])	
			lSX5	:= .T.
			RecLock("SX5",.T.)
	   
			For j:=1 To Len(aSX5[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
		EndIf
	EndIf
Next i

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSX6 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX6()
//  X6_FIL   X6_VAR     X6_TIPO    X6_DESCRIC X6_DSCSPA  X6_DSCENG  X6_DESC1 X6_DSCSPA1 X6_DSCENG1
//  X6_DESC2 X6_DSCSPA2 X6_DSCENG2 X6_CONTEUD X6_CONTSPA X6_CONTENG X6_PROPRI

Local aSX6   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''
              
aEstrut := {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

aAdd(asx6,{"  ", "MV_VL10925", "N", "Valor maximo para dispensa do calculo do imposto.",  "Valor maximo para dispensa do calculo do imposto.", "Valor maximo para dispensa do calculo do imposto.", "",                                           "", "", "",                                                  "","","5000","5000","5000","S","S"})
aAdd(asx6,{"  ", "MV_RF10925", "D", "Data inicio da aplicacao da lei 10925 no sistema.",  "Data inicio da aplicacao da lei 10925 no sistema.", "Data inicio da aplicacao da lei 10925 no sistema.", "",                                                   "", "", "",                                                  "","","26/07/04","26/07/04","26/07/04","S","S"})
aAdd(asx6,{"  ", "MV_AB10925", "C", "Modalidade de tratamento da dispensa de retencao ",  "Modalidade de tratamento da dispensa de retencao ", "Modalidade de tratamento da dispensa de retencao ", "do PIS/Cofins/CSLL (1=Avaliacao por nota/titulo; ",  "do PIS/Cofins/CSLL (1=Avaliacao por nota/titulo; ", "do PIS/Cofins/CSLL (1=Avaliacao por nota/titulo; ", "2=Aval. por som. notas/tit. por cli/loja/mes/ano)", "2=Aval. por som. notas/tit. por cli/loja/mes/ano)","2=Aval. por som. notas/tit. por cli/loja/mes/ano)","2","2","2","S","S"})
aAdd(asx6,{"  ", "MV_RT10925", "C", "Permite alterar o modo de retencao.",                "Permite alterar o modo de retencao.", "Permite alterar o modo de retencao.", "(1=Calcula pelo sistema (Default);",                 "(1=Calcula pelo sistema (Default);", "(1=Calcula pelo sistema (Default);", "2=Efetua Retencao;3=Nao Efetua Retencao)",          "2=Efetua Retencao;3=Nao Efetua Retencao)","2=Efetua Retencao;3=Nao Efetua Retencao)","1","1","1","S","S"})
aAdd(asx6,{"  ", "MV_AC10925", "C", "Indica se o usuario tem permissa para alterar o ",   "Indica se o usuario tem permissa para alterar o ", "Indica se o usuario tem permissa para alterar o ", "modo de retencao (1=Permite alteracao (Default);",   "modo de retencao (1=Permite alteracao (Default);", "modo de retencao (1=Permite alteracao (Default);", "2=Nao permite alteracao)",                          "2=Nao permite alteracao)","2=Nao permite alteracao)","1","1","1","S","S"})
aAdd(asx6,{"  ", "MV_BX10925", "C", "Define o momento que os titulos de retencao ",       "Define o momento que os titulos de retencao ", "Define o momento que os titulos de retencao ", "serao gerados. (1=Na baixa do titulo;",              "serao gerados. (1=Na baixa do titulo;", "serao gerados. (1=Na baixa do titulo;", "2=Na emissao do titulo)",                           "2=Na emissao do titulo)","2=Na emissao do titulo)","1","1","1","S","S"})
aAdd(asx6,{"  ", "MV_MT10925", "C", "Verificar base de retencao pelo total ou apenas ",   "Verificar base de retencao pelo total ou apenas ", "Verificar base de retencao pelo total ou apenas ", "pelos titulos que retiveram impostos.",              "pelos titulos que retiveram impostos.", "pelos titulos que retiveram impostos.", "(1=Todos;2=Somente os que retiveram)",  "(1=Todos;2=Somente os que retiveram)","(1=Todos;2=Somente os que retiveram)","1","1","1","S","S"})
aAdd(asx6,{"  ", "MV_BS10925", "C", "Indica se o calculo da retencao sera baseado nos ",  "Indica se o calculo da retencao sera baseado nos ", "Indica se o calculo da retencao sera baseado nos ", "valores passiveis de retencao ou no total da nota/", "valores passiveis de retencao ou no total da nota/", "valores passiveis de retencao ou no total da nota/", "parcela. 1=Base dos impostos/2=Valor da nota",      "parcela. 1=Base dos impostos/2=Valor da nota","parcela. 1=Base dos impostos/2=Valor da nota","1","1","1","S","S"})
aAdd(asx6,{"  ", "MV_NCCRET",  "C", "Cria ou nao o titulo de adiantamento qdo titulo ",   "Cria ou nao o titulo de adiantamento qdo titulo ", "Cria ou nao o titulo de adiantamento qdo titulo ", "retentor for menor que os impostos.",                "retentor for menor que os impostos.", "retentor for menor que os impostos.", "(1=Cria;2=Nao Cria)", "(1=Cria;2=Nao Cria)","(1=Cria;2=Nao Cria)","2","2","2","S","S"})
aAdd(asx6,{"  ", "MV_MINPIS",  "N", "Valor base para geracao de titulos pela rotina ",    "Valor base para geracao de titulos pela rotina", "Valor base para geracao de titulos pela rotina", "de apuracao do PIS Lei 9.430/96, art 68.",           "de apuracao do PIS Lei 9.430/96, art 68.", "de apuracao do PIS Lei 9.430/96, art 68.", "", "","","0","0","0","S","S"})
aAdd(asx6,{"  ", "MV_MINCOF",  "N", "Valor base para geracao de titulos pela rotina ",    "Valor base para geracao de titulos pela rotina ", "Valor base para geracao de titulos pela rotina ", "de apuracao da Cofins. Lei 9.430/96, art.68",        "de apuracao da Cofins. Lei 9.430/96, art.68", "de apuracao da Cofins. Lei 9.430/96, art.68", "", "","","0","0","0","S","S"})
aAdd(asx6,{"  ", "MV_DTCORTE", "D", "Data limite utilizada no relatório MATR906 para ",   "Data limite utilizada no relatório MATR906 para ", "Data limite utilizada no relatório MATR906 para ", "cálculo da apuração do PIS/COFINS.",                 "cálculo da apuração do PIS/COFINS.", "cálculo da apuração do PIS/COFINS.", "", "","","01/02/04","01/02/04","01/02/04","S","S"})
aAdd(asx6,{"  ", "MV_ALIQCOL", "L", "Utilizado para diferenciar a aliquota de PIS / ",    "Utilizado para diferenciar a aliquota de PIS / ", "Utilizado para diferenciar a aliquota de PIS / ", "COFINS dos parametros MV_TXPIS e MV_TXCOF.",         "COFINS dos parametros MV_TXPIS e MV_TXCOF.", "COFINS dos parametros MV_TXPIS e MV_TXCOF.", "", "","","F","F","F","S","S"})
aAdd(asx6,{"  ", "MV_LJ10925", "C", "Considerar para verificacao de valores de retencao", "Considerar para verificacao de valores de retencao", "Considerar para verificacao de valores de retencao ", "os valores de todas as lojas do cliente ",          " os valores de todas as lojas do cliente ", " os valores de todas as lojas do cliente ", "(1=Loja atual;2=Todas as lojas)", "(1=Loja atual;2=Todas as lojas)", "(1=Loja atual;2=Todas as lojas)","1","1","1","S","S"})
aAdd(asx6,{"  ", "MV_BP10925", "C", "Define se deve considerar no valor de pagamento,",   "Define se deve considerar no valor de pagamento,", "Define se deve considerar no valor de pagamento,", "o valor bruto da baixa parcial ou o valor liquido",  "o valor bruto da baixa parcial ou o valor liquido", "o valor bruto da baixa parcial ou o valor liquido","considerando os impostos.(1=Vl Bruto/2=Vl Liquido)","considerando os impostos.(1=Vl Bruto/2=Vl Liquido)","considerando os impostos.(1=Vl Bruto/2=Vl Liquido)","1","1","1","S","S"})
							 		 
ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek("  "+aSX6[i,2]) .And. !dbSeek(cFilAnt+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2] //+ ":"+aSX6[i,4]+aSX6[i,7]+aSX6[i,10]+CHR(13)+CHR(10)
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			cTexto += "Incluido o parametro " + aSX6[i,2] + Chr(13) + Chr(10)			
		Else
			cTexto += "O parametro " + aSX6[i,2] + " ja existe e nao foi alterado." + Chr(13) + Chr(10)
		EndIf
		
	EndIf
Next i

//If lSX6
	cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+ Chr(13) + Chr(10) + cTexto + Chr(13) + Chr(10)
//Else
//	cTexto := 'Incluídos novos parametros. Verifique as suas configuracoes e funcionalidades : '+ Chr(13) + Chr(10) + cTexto + Chr(13) + Chr(10)
//EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSX7 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX7()
//  X7_CAMPO X7_SEQUENC X7_REGRA X7_CDOMIN X7_TIPO X7_SEEK X7_ALIAS X7_ORDEM X7_CHAVE X7_PROPRI X7_CONDIC

Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

If (cPaisLoc == "BRA")
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
Else
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
EndIf                        


ProcRegua(Len(aSX7))

dbSelectArea("SX7")
dbSetOrder(1)
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !dbSeek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)
	   
			For j:=1 To Len(aSX7[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
		EndIf
	EndIf
Next i

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSXA ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSXA()
//"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"

Local aSXA   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local aSX3	 := {}
Local nX		 := 0



If (cPaisLoc == "BRA")
	aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
Else
	aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
EndIf	

ProcRegua(Len(aSXA))

dbSelectArea("SXA")
dbSetOrder(1)
For i:= 1 To Len(aSXA)
	If !Empty(aSXA[i][1])
		If !dbSeek(aSXA[i,1]+aSXA[i,2])
			RecLock("SXA",.T.)
			For j:=1 To Len(aSXA[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXA[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
		EndIf
	EndIf
Next i

aSX3 := {}
                
dbSelectArea("SX3")
dbSetOrder(2)
For nx := 1 to Len(aSX3)
	If dbSeek(aSX3[nx][1])
		RecLock("SX3",.F.)
		SX3->X3_FOLDER := aSX3[nx][2]
		MsUnlock()
	EndIf
Next

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSXB ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSXB()
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM 

Local aSXB   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])	
			RecLock("SXB",.T.)
	   
			For j:=1 To Len(aSXB[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
		EndIf
	EndIf
Next i

Return(.T.)
