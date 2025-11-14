/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TDCEA003  º Autor ³ Antonio Cordeiro   º Data ³ JUNHO/2002  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³Manutencao No Cadastro de Medicoes Diarias                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Template Estoque de Combustiveis (DCLEST)                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºArquivos  ³ LBA - Apuracao do Fator                                    º±±
±±º          ³ LB2 - Cadastro de Tanques                                  º±±
±±º          ³ LB3 - Medicoes Diarias                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

#include "rwmake.ch"
Template Function TDCEA003()
SetPrvt("CCADASTRO,AROTINA,")

CHKTEMPLATE("DCLEST")

cCadastro := "Cadastro de Medicoes Diarias"

aROTINA := {{"PESQUISAR","AXPESQUI",0,1},{"VISUALIZAR","AXVISUAL",0,2},{"INCLUI","T_TDCEA03I",0,3},{"ALTERAR","T_TDCEA03A()",0,4},{"EXCLUIR","T_TDCEA03T",0,5},{"Faixas com Fatores","T_TDCEA03F()",0,4}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ No caso do ambiente DOS, desenha a tela padrao de fundo             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("LB3")
cDelFunc:="T_TDCEA03EXC()"
dbSetOrder(1)
mBrowse( 6,1,22,75,"LB3")
Return


Template Function TDCEA03F()        
Local nQ:=0, J:=0
Local nContador:=0

SetPrvt("NOPCX,CTABELA,AFILIAIS,CEMPRESA,NREGSM0,AHEADER")
SetPrvt("NUSADO,X5_FILIAL,X5_TABELA,X5_CHAVE,X5_DESCRI,CCHAVE")
SetPrvt("CDESCRI,ACOLS,NQ,NLINGETD,CTITULO,AC")
SetPrvt("AR,ACGD,CLINHAOK,CTUDOOK,N,NFILIAIS")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TDCEA03F ³ Autor ³ Antonio Cordeiro      ³ Data ³ 28/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Edicao da tabela LBA - FAIXA HORARIA                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Template Combustiveis                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


#IFDEF PROTHEUS
	SetPrvt("NOPCX,NUSADO,AHEADER,ACOLS,CCHAVE,CDESCRI")
	SetPrvt("NLINGETD,CTITULO,AC,AR,ACGD,CLINHAOK,CTUDOOK,AFILIAIS,CEMPRESA,NREGSM0")
#ENDIF

//+--------------------------------------------------------------+
//¦ Opcao de acesso para o Modelo 2                              ¦
//+--------------------------------------------------------------+
// 3,4 Permitem alterar getdados e incluir linhas
// 6 So permite alterar getdados e nao incluir linhas
// Qualquer outro numero so visualiza

nOpcx   := 3
cCHAVE  := DTOS(LB3->LB3_DATA)+LB3->LB3_COD  // Tabela 93 Regiao de Vendas
Private cLinhaOk  :="T_DCEA03LinhaOk()"      //Validacao a cada linha da getdados
Private cTudoOk      :="T_TudoOk()" //Validacao ao confirmar

//+--------------------------------------------------------------+
//¦ Montando aHeader                                             ¦
//+--------------------------------------------------------------+

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("LBA")

aHeader := {}
nUsado  := 0

While !Eof() .And. (X3_ARQUIVO == "LBA")
	If X3Uso(X3_USADO) .AND. cNivel >= X3_NIVEL
		If AllTrim(X3_CAMPO) $ "LBA_DATA/LBA_COD/LBA_DESC/LBA_ITEM"
		else
			nUsado := nUsado + 1
			IF ALLTRIM(X3_CAMPO)=="LBA_TANQUE"
				SX3->(aAdd(aHeader,{	Trim(X3_TITULO), X3_CAMPO, X3_PICTURE,;
				X3_TAMANHO, X3_DECIMAL,"EXISTCPO('LB2',M->LBA_TANQUE)",;
				X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } ))
			ELSE
				SX3->(aAdd(aHeader,{	Trim(X3_TITULO), X3_CAMPO, X3_PICTURE,;
				X3_TAMANHO, X3_DECIMAL,X3_VLDUSER,;
				X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } ))
				
			ENDIF
			//AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE, X3_TAMANHO, X3_DECIMAL,;
			//"!Empty(M->" + AllTrim(X3_CAMPO) + ")", X3_USADO  , X3_TIPO,;
			//X3_ARQUIVO, X3_CONTEXTO })
		EndIf
	Endif
	dbSkip()
End

//+--------------------------------------------------------------+
//¦ Variaveis do Cabecalho do Modelo 2                           ¦
//+--------------------------------------------------------------+

dData   := LB3->LB3_DATA
cCod    := LB3->LB3_COD
cDesc   := LB3->LB3_DESC

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona os itens da tabela conforme a filial corrente      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//+--------------------------------------------------------------+
//¦ Montando aCols                                               ¦
//+--------------------------------------------------------------+
aCols    := {}
DBSELECTAREA("LBA")
DBSETORDER(1)
IF DBSEEK(XFILIAL()+DTOS(LB3->LB3_DATA)+LB3->LB3_COD)
	While !Eof() .And. LBA->LBA_FILIAL == LB3->LB3_FILIAL .And. LBA->LBA_DATA == LB3->LB3_DATA .AND. LBA->LBA_COD == LB3->LB3_COD
		Aadd(aCols, Array(nUsado+1))
		For nQ :=1 To nUsado
			aCols[Len(aCols),nQ] := FieldGet(FieldPos(aHeader[nQ,2]))
		Next
		aCols[Len(aCols),nUsado + 1] := .F.
	  	dbSkip()
	EndDo
ELSE
	AADD(aCols,Array(nUsado+1)) 

	For nQ := 1 To nUsado
		aCols[Len(aCols),nQ] := CriaVar(FieldName(FieldPos(aHeader[nQ,2])))
	Next
	aCols[Len(aCols),nUsado+1] := .F.
ENDIF

//+--------------------------------------------------------------+
//¦ Variaveis do Rodape do Modelo 2                              ¦
//+--------------------------------------------------------------+

nLinGetD :=0

//+--------------------------------------------------------------+
//¦ Titulo da Janela                                             ¦
//+--------------------------------------------------------------+

cTitulo := 'Tabela de fatores'

//+--------------------------------------------------------------+
//¦ Array com descricao dos campos do Cabecalho do Modelo 2      ¦
//+--------------------------------------------------------------+
// aC[n,1] = Nome da Variavel Ex.:"cCliente"
// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aC[n,3] = Titulo do Campo
// aC[n,4] = Picture
// aC[n,5] = Validacao
// aC[n,6] = F3
// aC[n,7] = Se campo e' editavel .t. se nao .f.

aC := {}
AADD(aC, {"dData" , {20,05}, "Data"      , "@!", " ", "", .F.})
AADD(aC, {"cCod"  , {20,58}, "Codigo"    , "@!", " ", "SB1", .F.})
AADD(aC, {"cDesc" , {36,05}, "Descricao" , "@!", " ", "", .F.})

//+--------------------------------------------------------------+
//¦ Array com descricao dos campos do Rodape do Modelo 2         ¦
//+--------------------------------------------------------------+
// aR[n,1] = Nome da Variavel Ex.:"cCliente"
// aR[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aR[n,3] = Titulo do Campo
// aR[n,4] = Picture
// aR[n,5] = Validacao
// aR[n,6] = F3
// aR[n,7] = Se campo e' editavel .t. se nao .f.

aR := {}

#IFDEF WINDOWS
	// AADD(aR,{"nLinGetD"  ,{120,10},"Linha na GetDados" ,"@E 999",,,.F.})
#ELSE
	// AADD(aR,{"nLinGetD"  ,{19,05},"Linha na GetDados"  ,"@E 999",,,.F.})
#ENDIF

//+--------------------------------------------------------------+
//¦ Array com coordenadas da GetDados no modelo2                 ¦
//+--------------------------------------------------------------+

aCGD := {60,10,118,300}
//+--------------------------------------------------------------+

//¦ Validacoes na GetDados da Modelo 2                           ¦
//+--------------------------------------------------------------+

//cLinhaOk := ""//(!Empty(aCols[n,2]) .Or. aCols[n,3])"  // .And. ExecBlock('YRFATA16',.F.,.F.)"
// Coloquei comentario, pois imagino
// que nesta funcao era tratado _nItem
// e aRecno, removi pois era desnecessario
// caso tenha algum tratamento de mensagem
// inclua somente ele
cTudoOk  := "AllwaysTrue()"

//+--------------------------------------------------------------+
//¦ Chamada da Modelo2                                           ¦
//+--------------------------------------------------------------+
// Se Modelo2() retornou .t., confirmou, caso contrario cancelou

// No Windows existe a funcao de apoio CallMOd2Obj() que retorna o
// objeto Getdados Corrente

//nA:=1
nContador:=1
n:=1
If Modelo2(cTitulo, aC, aR, aCGD, nOpcx, cLinhaOk, cTudoOk,,,,99,,,.T.)
	DBSELECTAREA('LBA')
	DBSETORDER(1)
	IF DBSEEK(XFILIAL()+dtos(dData)+cCod)
		WHILE LBA->LBA_DATA == dData .and. LBA->LBA_COD == cCod  .AND. ! EOF()
			RECLOCK('LBA',.F.)
			LBA->LBA_ITEM := '00'
			MSUNLOCK()
			DBSKIP()
		ENDDO
	ENDIF
	X:=1
	FOR nContador:= 1 to Len(aCols)
		If aCols[nContador, Len(aHeader) + 1] // Ultima posicao de cada elemento aCols
			// Determina se o registro foi excluido ou nao
		ELSE
			DBSELECTAREA('LBA')
			DBSETORDER(1)
			IF DBSEEK(XFILIAL()+dtos(dData)+cCod+"00")
				RECLOCK('LBA',.F.)
			ELSE
				RECLOCK('LBA',.T.)
			ENDIF
			LBA->LBA_FILIAL :=SM0->M0_CODFIL
			LBA->LBA_DATA   :=LB3->LB3_DATA
			LBA->LBA_COD    :=LB3->LB3_COD
			LBA->LBA_DESC   :=LB3->LB3_DESC
			LBA->LBA_ITEM   :=strzero(X,2)
			FOR J:=1 TO LEN(AHEADER)
			  LBA->&(AHEADER[J,2]):=aCols[nContador,j]
			NEXT
			
			//LBA->LBA_TANQUE :=aCols[n,1]
			//LBA->LBA_HORAIN :=aCols[n,2]
			//LBA->LBA_HORAFI :=aCols[n,3]
			//LBA->LBA_TEMP   :=aCols[n,4]
			//LBA->LBA_TEMPAM :=aCols[n,5]
			//LBA->LBA_DENSID :=aCols[n,6]
			//LBA->LBA_FATOR  :=aCols[n,7]
			MSUNLOCK()
			X:=X+1
		endif
	NEXT
	//nA:=nContador
	WHILE DBSEEK(XFILIAL()+dtos(dData)+cCod+"00")
		RECLOCK('LBA',.F.)
		DELETE RECORD RECNO()
		MSUNLOCK()
	ENDDO
endif
DbCommitAll()
Return

Template Function DCEA03LinhaOk()
Local I:=0
Local _lRet 	     := .T.
Local _nPosTanque    := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="LBA_TANQUE" })
Local _nPosHoraini   := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="LBA_HORAIN" })
Local _nPosHorafim   := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="LBA_HORAFI" })
Local _nPosTemp      := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="LBA_TEMP" })
Local _nPosTempAM    := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="LBA_TEMPAM" })
Local _nPosDensid    := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="LBA_DENSID" })
Local _nPosFator     := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="LBA_FATOR" })
                     
CHKTEMPLATE("DCLEST")
if (Empty(aCols[n,_nPosTanque]) .AND.;
	Empty(aCols[n,_nPosHoraini]) .AND.;
	Empty(aCols[n,_nPosHorafim]) .AND.;
	Empty(aCols[n,_nPosTemp]) .AND.;
	Empty(aCols[n,_nPosFator])) .OR.  aCols[n, Len(aHeader) + 1]
	_lRet := .T.
	aCols[n, Len(aHeader) + 1]:=.T.
ELSE
	IF Empty(aCols[n,_nPosTanque]) .OR.;
		Empty(aCols[n,_nPosHoraini]) .OR.;
		Empty(aCols[n,_nPosHorafim]) .OR.;
		Empty(aCols[n,_nPosTemp]) .OR.;
		Empty(aCols[n,_nPosFator])
		Help("",1,"OBRIGAT")
		_lRet := .F.
	endif
	IF _lret .AND. VAL(aCols[n,_nPosHoraini]) >= VAL(aCols[n,_nPosHorafim])
		MsgBox("Hora Inicial Maior ou Igual Hora Final","Atencao","Info")
		_lRet := .F.
	ENDIF
	
	IF _lRet
		FOR I:=1 TO LEN(ACOLS)
			IF I>1 .AND. VAL(aCols[I-1,_nPosHorafim]) <> VAL(aCols[I,_nPosHoraini]) .AND. ! aCols[I-1, Len(aHeader) + 1] .AND. !aCols[I, Len(aHeader) + 1];
			    .and. aCols[I-1,_nPosTanque] == aCols[I,_nPosTanque]
				MsgBox("Hora Inicial diferente da Hora Final Anterior ","Atencao","Info")
				_lRet:=.F.
			ENDIF
			IF  I < LEN(ACOLS) .AND. VAL(aCols[I+1,_nPosHoraIni]) <> VAL(aCols[I,_nPosHoraFim])   .AND. ! aCols[I+1, Len(aHeader) + 1] .AND. !aCols[I, Len(aHeader) + 1];
			    .and. aCols[I+1,_nPosTanque] == aCols[I,_nPosTanque]			
				MsgBox("Hora Final diferente da Hora Inicial Seguinte ","Atencao","Info")
				_lRet:=.F.
			ENDIF
		NEXT
	ENDIF
	
	IF _lret .AND. LB2->LB2_COD <> cCod
		LB2->(DBSEEK(XFILIAL()+aCols[n,_nPosTanque]))
		IF LB2->LB2_COD <> cCod
			MsgBox("Produto Nao Pertence a este Tanque","Atencao","Info")
			_lRet := .F.
		ENDIF
	ENDIF
	
ENDIF
Return(_lRet)

Template Function TDCEA03EXC()
If MsgYesNo("Confirma exclusao da Medicao?")
	DBSELECTAREA("LBA")
	dbsetorder(1)
	While dbseek(Xfilial()+dtos(LB3->LB3_DATA)+LB3->LB3_COD) .AND. ! EOF()
		RECLOCK("LBA",.F.)
		DELETE RECORD RECNO()
		MSUNLOCK()
	ENDDO
	DBSELECTAREA("LB3")
	Return(.T.)  
Else
	Return .F.
EndIf


Template Function TDCEA03A()
IF GETMV("MV_ULMES")>=LB3->LB3_DATA
	MsgBox("Fechamento ja Promovido para esta Data: "+DTOC(LB3->LB3_DATA),"Atencao","Info")
ELSE
	AxAltera("LB3",LB3->(RECNO()),4)
ENDIF
Return(.T.)

Template Function TDCEA03T()
IF GETMV("MV_ULMES")>=LB3->LB3_DATA
	MsgBox("Fechamento ja Promovido para esta Data: "+DTOC(LB3->LB3_DATA),"Atencao","Info")
ELSE
	AxDeleta("LB3",LB3->(RECNO()),5)
ENDIF
Return(.T.)

Template Function TDCEA03I()
IF GETMV("MV_ULMES")>=DDATABASE
	MsgBox("Fechamento ja Promovido para esta Data: "+DTOC(DDATABASE),"Atencao","Info")
ELSE
	AxInclui("LB3",LB3->(RECNO()),3)
ENDIF
Return(.T.)
