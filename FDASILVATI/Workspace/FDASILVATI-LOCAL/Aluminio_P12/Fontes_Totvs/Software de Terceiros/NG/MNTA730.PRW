#INCLUDE "MNTA730.ch"
#INCLUDE "PROTHEUS.CH"

#DEFINE _nVERSAO 08 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTA730  ³ Autor ³ Vitor Emanuel Batista ³ Data ³10/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de cadastro de Check List Padrao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Manutencao de Ativos                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA730()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Guarda conteudo e declara variaveis padroes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

Private lSeqFam := NGCADICBASE("TTD_SEQFAM","A","TTD",.F.) .And. NGRETORDEM("TTE","TTE_FILIAL + TTE_CODFAM + TTE_TIPMOD + TTE_SEQFAM + TTE_ETAPA",.T.) != 0
Private nOrd    := If(lSeqFam,3,1)
Private aCols	  := {}
Private aHeader := {}

If !AliasInDic("TTD")
	NGINCOMPDIC("UPDMNT27","00000030434/2009")
	NGRETURNPRM(aNGBEGINPRM)
	Return
Endif

Private aRotina := MenuDef(lSeqFam)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCADASTRO := STR0001 //"Cadastro de Check List Padrao"

Private cPrograma := "MNTA730"
Private aCHKDEL   := {}
Private bNGGrava  := { || MNT730VGR() }
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³aCHKDEL array que verifica a INTEGRIDADE REFERENCIAL na exclu-³
//³s„o do registro.                                              ³
//³                                                              ³
//³1 - Chave de pesquisa                                         ³
//³2 - Alias de pesquisa                                         ³
//³3 - Ordem de pesquisa                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCHKDEL := If(!lSeqFam,{{'TTD->TTD_CODFAM + TTD->TTD_TIPMOD',"TTF",2}},{{'TTD->TTD_CODFAM + TTD->TTD_TIPMOD + TTD->TTD_SEQFAM',"TTF",2}})

aCHOICE := {}
aVARNAO := {}

aGETNAO :=	{	{ "TTE_CODFAM" , "M->TTD_CODFAM"},	;
				{ "TTE_TIPMOD" , "M->TTD_TIPMOD"}	}

 

cGETWHILE := If(lSeqFam,"TTE_FILIAL == xFilial('TTE') .And. TTE->TTE_CODFAM == M->TTD_CODFAM .And. TTE->TTE_TIPMOD == M->TTD_TIPMOD .And. TTE->TTE_SEQFAM == M->TTD_SEQFAM",;
						"TTE_FILIAL == xFilial('TTE') .And. TTE->TTE_CODFAM == M->TTD_CODFAM .And. TTE->TTE_TIPMOD == M->TTD_TIPMOD")
cGETMAKE  := If(lSeqFam,"TTD->TTD_CODFAM + TTD->TTD_TIPMOD + TTD->TTD_SEQFAM","TTD->TTD_CODFAM + TTD->TTD_TIPMOD")
cGETKEY   := If(lSeqFam,"M->TTD_CODFAM + M->TTD_TIPMOD + M->TTD_SEQFAM + M->TTE_ETAPA","M->TTD_CODFAM + M->TTD_TIPMOD + M->TTE_ETAPA")
cGETALIAS := "TTE"
cTUDOOK   := "AllwaysTrue()"
cLINOK    := "MNT730LINOK()"

dbSelectArea("TTE")
dbSetOrder(nOrd)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TTD")
dbSetOrder(1)
mBrowse(6,1,22,75,"TTD") 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna conteudo de variaveis padroes       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT730VGR  ³ Autor³ Vitor Emanuel Batista ³ Data ³13/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se ja existe Check List Padrao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA730                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MNT730VGR()

If lSeqFam
	If INCLUI
		dbSelectArea("TTE")
		dbSetOrder(nOrd)
		If dbSeek(xFilial("TTD") + M->TTD_CODFAM + M->TTD_TIPMOD + TTD_SEQFAM)
			Help(" ",1,"JAGRAVADO")
			Return .F.		
		EndIf	
	EndIf
Else
	If INCLUI
		dbSelectArea("TTE")
		dbSetOrder(nOrd)
		If dbSeek(xFilial("TTD") + M->TTD_CODFAM + M->TTD_TIPMOD)
			Help(" ",1,"JAGRAVADO")
			Return .F.		
		EndIf	
	EndIf
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT730LINOK³ Autor³ Vitor Emanuel Batista ³ Data ³10/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consiste Linha                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA730                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT730LINOK()
Local nETAPA, nQtd, cETAPA
Store 0 to nETAPA,nQtd

nETAPA := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TTE_ETAPA" })
nALTA  := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TTE_ALTA" })
nMEDIA := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TTE_MEDIA" })
nBAIXA := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TTE_BAIXA" })
nSERVI := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TTE_SERVIC" })
nSEQFA := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TTE_SEQFAM" })

nMax := Len(aCols[n])

cETAPA := aCols[n][nETAPA]
aEval(aCOLS, {|x| If( (x[nETAPA] == cETAPA .And. !x[nMax]), nQtd++, NIL ) })

If nQtd > 1 .And. !Empty(cETAPA)
   Help(" ",1,"JAEXISTINF")
   Return .F.
Endif

If ((aCols[n][nALTA] == "O") .Or. (aCols[n][nMEDIA] == "O") .Or.;
   (aCols[n][nBAIXA] == "O") ) .And. Empty(aCols[n][nSERVI])
   	MsgAlert(STR0004,STR0003) //"Deverá ser preenchido campo Serviço, se o evento de umas das Criticidades for Gerar O.S"###"Atenção"
   	Return .F.
EndIf

// Adiciona numero sequencial da familia no acols
If Empty(aCols[n][nSEQFA])
	aCols[n][nSEQFA] := M->TTD_SEQFAM
EndIf

PutFileInEof("TTE")
Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VCRCHKSER³ Autor ³ Vitor Emanuel Batista ³ Data ³25/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consite campo servico                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA730                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT730CHKSER()
Local cSerefor  := Alltrim(GETMV("MV_NGSEREF"))
Local cSercons  := Alltrim(GETMV("MV_NGSECON"))

If !ST4->(dbSeek(xFilial('ST4') + M->TTE_SERVIC))
   Help(" ",1,"SERVICONAOEXIST")
   Return .F.
Else
   If NGFUNCRPO("NGSERVBLOQ",.F.) .And. !NGSERVBLOQ(M->TTE_SERVICO)
      Return .f.
   EndIf
EndIf

If !STE->(dbSeek(xFilial('STE') + ST4->T4_TIPOMAN))
   Help(" ",1,"TIPONAOEXIST")
   Return .F.
EndIf

If STE->TE_CARACTE != "C"
   Help(" ",1,"SERVNAOCORRET")
   Return .F.
EndIf

If Alltrim(M->TTE_SERVICO) == cSerefor .OR. Alltrim(M->TTE_SERVICO) == cSercons
	MsgStop(STR0013)
	Return .F.	
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Vitor Emanuel Batista ³ Data ³10/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³    1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef(lSeqFam)

Local cSEQFAM := ""
Local aROTINA := {}

If lSeqFam
	cSEQFAM := "TTD->TTD_SEQFAM"
Else
	cSEQFAM := ""
EndIf

aROTINA := {	{STR0010, "AxPesqui"  , 0 , 1},;		//"Pesquisar"
				{STR0005, "NGCAD02"   , 0 , 2},;		//"Visualizar"
				{STR0006, "NGCAD02"   , 0 , 3},;		//"&Incluir"
				{STR0007, "NGCAD02"   , 0 , 4},;		//"Alterar"
				{STR0008, "NGCAD02"   , 0 , 5 , 3},;	//"Excluir"
				{STR0014, "NG730COPY" , 0 , 4},;		//"Copiar"
				{STR0009, "MNTR205(TTD->TTD_CODFAM,TTD->TTD_TIPMOD," + cSEQFAM + ")" , 0, 6}}  //"Imprimir"
Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ MNTA730  ºAutor  ³Bruno Souza         º Data ³  19/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para incrementar a sequencia do check list.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MNTA730                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT730SEQ()

Local aArea		:= getArea()
Local aAreaTTD	:= TTD->(getArea())
Local cSeq			:= ""
   
NGIFDBSEEK("TTD",M->TTD_CODFAM + M->TTD_TIPMOD,1)
cSEQ 				:= TTD->TTD_SEQFAM

While !Eof() .And. TTD->TTD_FILIAL == xFILIAL("TTD") .And.;
	TTD->TTD_CODFAM == M->TTD_CODFAM .And. TTD->TTD_TIPMOD == M->TTD_TIPMOD
	
	If TTD->TTD_SEQFAM > cSEQ
 		cSEQ 		:= TTD->TTD_SEQFAM
	Endif
	Dbskip()
End

M->TTD_SEQFAM 	:= If(Empty(cSEQ),"001",Soma1Old(cSEQ))

restArea(aAreaTTD)
restArea(aArea)

//Altera o aCols para que o mesmo esteja com a Sequência conforme o check list.
MNT730ACO(aCols)

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} NG730COPY
Copia Check List que esta selecionado

@author Rodrigo Luan Backes
@since 23/07/2015
@version 1.0
@return Lógico
/*/
//---------------------------------------------------------------------
Function NG730COPY()
Local   nRecno	:= TTD->(Recno()),lOk	:= .T.
Private lCopia	:= .F.

If xFilial("TTD")	!= TTD->TTD_FILIAL .Or. (TTD->(EoF()) .And. TTD->(Bof()))
	HELP(" ",1,"ARQVAZIO")
	lOk := .F.
EndIf

If lOk
	lCopia			:= .T.
	NG730FOLD("TTD",nRecno,3)
	lCopia			:= .F.
EndIf

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} NG730FOLD
Função para montagem da tela de cópia

@author Rodrigo Luan Backes
@since 24/07/2015
@version 1.0
@return 
/*/
//---------------------------------------------------------------------
Function NG730FOLD(cALIAS,nREG,nOPCX,lWalkThru,nLinGet)

Local LVar01		:= 1, nLinhas := 0, bCampo
Local i, x, nX2, ah, ny, sc, nc, aNAO, cKey, cCampo
Local cFilCaP		:= xFilial(cAlias)
Local cFilCaF		:= xFilial(cGetAlias)
Local aNoFields	:= {}
Local lCLICK
Local lDelOk
Local aNgCadBtn	:= {}
Local GetList		:= {}
Local lChgLiNG	:= .f. //Indica se deverá executar bloco de codigos ao mudar de linha na GetDados
Local nIndex		:= (cAlias)->(IndexOrd())
Local nSaveSX8SQT	:= GETSX8LEN() 

Default nLinGet	:= 3000
Private lWalkT	:= NGWALKTHRU(lWalkThru)
Private oDlg, oGet, nLinNG, oMenu

//Monta a entrada de dados do arquivo
Private aTELA[0][0], aGETS[0], aHeader[0], aCOLS[0], Continua, nUsado := 0
Private aAC		:= {STR0001, STR0002}, aCRA := {STR0002, STR0003, STR0001} //"Abandona"###"Confirma"###"Confirma"###"Redigita"###"Abandona"
Private aSize		:= MsAdvSize( , .f., 430), aObjects := {}
Aadd(aObjects, {050, 050, .t., .t.})
Aadd(aObjects, {100, 100, .t., .t.})
aInfo				:= {aSize[1], aSize[2], aSize[3], aSize[4], 0, 0}
aPosObj			:= MsObjSize(aInfo, aObjects, .t.)

bCampo		:= {|nCPO| Field(nCPO)}
lCLICK		:= (VALTYPE(aSMENU)   == "A") .And. Len(aSMENU) > 0
lFIELD		:= (VALTYPE(aCHOICE)  == "A")
lGRAVA		:= (TYPE("bNGGRAVA")  == "B")
lNGWHEN	:= (TYPE("bNGWHEN")   == "B")
lDELRE		:= (TYPE("bNGDELRE")  == "B")
lRELAC		:= (TYPE("aRELAC")    == "A")
lNG2GET	:= (TYPE("aNGPOSGET") == "A")
lCHKSQL	:= (TYPE("aChkSql")   == "A")
lChgLiNG	:= (TYPE("bChgLiNG")  == "B") //Bloco de codigos executado ao mudar de linha na GetDados
lDelOk		:= (TYPE("cDelOk")    == "C")

cFuCad02A	:= If(TYPE("NGCAD02FA") <>  "U", NGCAD02FA, "AllwaysTrue() ")  // Bloco de codigos na alteracao do item da getdados.
cFuCad02D	:= If(TYPE("NGCAD02FD") <>  "U", NGCAD02FD, "AllwaysTrue() ")  // Bloco de codigos na exclusao do item da getdados.
lTesGGet	:= TYPE("cCondGGet") == "C"

If TYPE("aNGBUTTON") == "A"
	aNgCadBtn	:= aClone(aNGBUTTON)
EndIf

If TYPE("aCHKDEL") != "A"
	aCHKDEL	:= {}
Endif

If lFIELD
	lFIELD		:= !Empty(aCHOICE)
Endif
If !lNG2GET
	aNGPOSGET	:= {80, 1, 140, 315}
Endif
dbSelectArea(cALIAS)
dbSetOrder(1)
FOR i := 1 TO FCount()
	M->&(EVAL(bCampo, i)) := &(EVAL(bCampo, i))
Next i

If lRELAC
	For i := 1 to Len(aRELAC)
		cCampo		:= "M->" + aRELAC[i][1]
		cRelac		:= aRELAC[i][2]
		&cCampo.	:= &cRelac
	Next
Endif

//Monta o aHEADER e o aCOLS da Getdados
aNAO := {}
For i := 1 to Len(aGETNAO)
	AAdd(aNAO, aGETNAO[i][1])
Next

If !lWalkT
	aHeader	:= CABECGETD(cGETALIAS, aNAO)
	cKey		:= &cGETMAKE.
	aCOLS		:= MAKEGETD(cGETALIAS, cKEY, aHeader, cGETWHILE, , lWalkT)
	If Empty(aCOLS)
		aCOLS	:= BLANKGETD(aHeader)
	Endif
Else
	aNoFields	:= aClone(aNAO)
	cKey		:= &cGETMAKE.
	FillGetDados( nOpcx, cGETALIAS, 1, cKEY, {|| }, {|| .T.}, aNoFields, , , , {|| NGMontaAcols(cGETALIAS, cKey, cGETWHILE)})
	
	If Empty(aCols)
		aCOLS	:= BLANKGETD(aHeader)
	Endif
EndIf

//Libera a alteração dos campos TTD_CODFAM e TTD_TIPMOD.
MNT730LIB()

If lNGWHEN
	Eval(bNGWHEN)
Endif

aPos1	:= {15, 1, 78, 315}
nOpca	:= 0
DEFINE MSDIALOG oDlg TITLE Ccadastro From aSize[7], 0 To aSize[6], aSize[5] OF oMainWnd PIXEL
oPanel			:= TPanel():New(0, 0, Nil, oDlg, Nil, .T., .F., Nil, Nil, 0, 0, .T., .F. )
oPanel:Align	:= CONTROL_ALIGN_ALLCLIENT
oEnchoice		:= If(lFIELD, Msmget():New(cALIAS, nReg, nopcx, , , , aCHOICE, aPosObj[1], , 3, , , , oPanel),;
Msmget():New(cALIAS, nReg, nopcx, , , , , aPosObj[1], , 3, , , , oPanel))
oEnchoice:oBox:Align := CONTROL_ALIGN_TOP

oGet := MSGetDados():New(aPosObj[2, 2], aPosObj[2, 2], aPosObj[2, 3], aPosObj[2, 4], nOpcx, cLINOK, cTUDOOK, "", If(nOpcx == 2, .F., .T.), , , , nLinGet, , , , If(lDelOk, cDelOk, Nil), oPanel)
oGet:oBrowse:Align	:= CONTROL_ALIGN_ALLCLIENT

If lCLICK
	NGPOPUP(aSMenu, @oMenu, oPanel)
	oPanel:bRClicked:= { |o, x, y| oMenu:Activate(x, y, oPanel)}
Endif

If lChgLiNG
	oGet:oBrowse:bChange:= {|| NGCAD02SPB() .And. bChgLiNG}
Else
	oGet:oBrowse:bChange := {|| NGCAD02SPB()} // NOVA LINHA SEM INFORMAÇÕES
EndIf

//Incrementa o campo Sequência do check list.
MNT730SEQ()

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {||nOpca:=1, If(oGET:TUdoOK(), If(!obrigatorio(aGets, aTela), nOpca := 0, If(!Eval(bNGGRAVA), nOpca := 0, oDlg:End())), nOpca := 0)}, {||oDlg:End()},;
			AlignObject(oDlg, {oEnchoice:oBox, oGet:oBrowse}, 1), aNgCadBtn)

If nOPCA == 1
	//Atualiza o arquivo principal (cALIAS)
	DbSelectArea(cALIAS)
	For ah := 1 to Len(aVARNAO)
		xx   := aVARNAO[ah][1]
		yy   := aVARNAO[ah][2]
		If !empty(yy)
			&xx. := &yy.
		Endif
	Next
	RecLock(cAlias, .T.)
	For ny := 1 To FCOUNT()
		nx := "M->" + FieldName(ny)
		If "_FILIAL"$Upper(nx)
			FieldPut(ny, cFilCaP)
		Else
			CC := &NX.
			IF TYPE("CC") != "M"
				FieldPut(ny, &nx.)
			ENDIF
		Endif
	Next ny
	//Manipula campos MEMO
	If Type("aMemos") == "A"
		For nX2 := 1 to Len(aMemos)
			cVar := aMemos[nX2][2]
			cAliasMemo := If(len(aMemos[nX2]) == 3, aMemos[nX2][3], Nil)
			MSMM(, TamSx3(aMemos[nX2][2])[1], , &cVar, 1, , , cAlias, aMemos[nX2][1], cAliasMemo)
		Next nX2
	Endif
	(cALIAS)->(MSUNLOCK())
	
	//Atualiza o arquivo da getdados (cGETALIAS)
	dbSelectArea(cGETALIAS)
	cScan := " "
	For sc := 1 to FCOUNT()
		xx := Trim( Upper( FieldName(sc) ) )
		xx := aScan(aHeader, {|x| Trim(Upper(x[2])) == xx})
		If xx > 0
			If !empty(cScan); cScan += ".and."; End
			cSCAN += aHeader[xx][2] + " == aCOLS[nLinNG][" + STRZERO(xx, 2) + "]"
		Endif
	Next
	
	//Verifica se houve alteracao na linha da get dados e exclui o registro
	lLinhaD := .f.
	For ah := 1 To Len(aCOLS)
		If Atail(aCols[ah])
			lLinhaD := .t.
			Exit
		EndIf
	Next ah
	If lLinhaD
		// Salva e ordena a aCOLS pelos itens deletados
		nUltCol	:= Len(aCOLS[1])
		aCOLSO 	:= Aclone(aCOLS)
		aCOLSO 	:= Asort(aCOLS, , , {|x, y| x[nUltCol ] < y[nUltCol ]})
		nTamAM 	:= Len(aCOLSO)+1
		aCOLS  	:= {}
		For ah := 1 To Len(aCOLSO)
			Aadd(aCOLS, aCOLSO[nTamAM-ah])
		Next ah
	EndIf
	// Fim do bloco de código

	DbSeek(cFilCaF+&cGETMAKE.)
	Do While !eof() .and. &cGETWHILE.
		lDel := .t.
		For nc := 1 to Len(aCOLS)
			nLinNG := nc
			If &cScan.
				lDel := .f.
			Endif
		Next
		If lDel
			RecLock(cGetAlias, .F.)
			DbDelete()
			(cGetAlias)->(MSUNLOCK())
		Endif
		DbSkip()
	EndDo
	
	For nc := 1 to Len(aCOLS)
		//criando as variaveis da getdados
		lGravaGet := .F.
		If lTesGGet
			cGetCha := Strtran(cGETKEY, "+", ",")
			cGetCha := Strtran(cGetCha, "M->", "")
			vGetCha := StrTokArr(cGetCha, ',')
			cChaGet := ""
			vCampoS := {}
			For ah := 1 To Len(vGetCha)
				cChaVGet := Alltrim(vGetCha[ah])
				nPosH := Ascan(aHeader, {|x| Alltrim(Trim(Upper(x[2]))) == cChaVGet})
				If nPosH > 0
					cChaGet := ' "aCOLS['+Alltrim(Str(nc, 3))+','+Alltrim(Str(nPosH, 3))+']" '
					cGetGeN := SubS(cChaGet, 3, Len(cChaGet)-4)
					cCondGGet := Strtran(cCondGGet, cChaVGet, cGetGeN)
				EndIf
			Next ah
			
			If &(&(cCondGGet))
				lGravaGet := .T.
			EndIf
		Else
			If !empty(aCOLS[nc][1])
				lGravaGet := .T.
			EndIf
		EndIf
		
		If lGravaGet
			// Fim do bloco
			For ah := 1 to Len(aHeader)
				xx   := "m->" + aheader[ah][2]
				&xx. := aCOLS[nc][ah]
			Next
			For ah := 1 to Len(aGETNAO)
				xx   := "m->" + aGETNAO[ah][1]
				yy   := aGETNAO[ah][2]
				If !empty(yy)
					&xx. := &yy.
				Endif
			Next
			//Excluindo registros se a linha da get dados marcada para exclusao
			If aCOLS[nc][ Len(aCOLS[nc]) ]
				If DbSeek(cFilCaF + &cGETKEY.)
					RecLock(cGetAlias, .F.)
					DbDelete()
					(cGetAlias)->(MSUNLOCK())
				Endif
				Loop
			Endif
			//Atualiza o registro conforme a getdados
			If !DbSeek(cFilCaF + &cGETKEY.)
				RecLock(cGetAlias, .T.)
			Else
				RecLock(cGetAlias, .F.)
			Endif
			For ny := 1 To FCOUNT()
				nx := "m->" + FieldName(ny)
				If "_FILIAL"$Upper(nx)
					FieldPut(ny, cFilCaF)
				Else
					If Type(nx)$"CNDMT"
						FieldPut(ny, &nx.)
					Endif
				Endif
			Next ny
			(cGetAlias)->(MSUNLOCK())
		Endif
	Next nc
	EvalTrigger() // Processa Gatilhos
	
	If nOPCA == 1
		ConfirmSX8()
	Endif
Endif

If nOPCA != 1
	If nSaveSX8SQT < GETSX8LEN() //Verificar se o conteudo SX8 não é chamado de outra Rotina
		RollBackSX8()
	EndIf   	
Endif

(cAlias)->(dbSetorder(nIndex))

Return nOPCA

//---------------------------------------------------------------------
/*/{Protheus.doc} MNT730ACO
Funcao para alterar a sequencia da etapa de acordo com o check list.

@author Rodrigo Luan Backes
@since 28/07/2015
@version 1.0
@return 
/*/
//---------------------------------------------------------------------
Function MNT730ACO(aCols)
	Local i := 0
	DbSelectArea("TTD")
	
	For i := 1 To Len(aCols)
		aCols[i][8] := M->TTD_SEQFAM
		Dbskip()
	End
	
Return .T.


//---------------------------------------------------------------------
/*/{Protheus.doc} MNT730LIB
Funcao para liberar a alteração dos campos TTD_CODFAM e TTD_TIPMOD.

@author Rodrigo Luan Backes
@since 28/07/2015
@version 1.0
@return 
/*/
//---------------------------------------------------------------------
Function MNT730LIB()
	//Torna os campos TTD_CODFAM e TTD_TIPMOD vazios.
	DbSelectArea("TTD")
	M->TTD_CODFAM := "      "
	M->TTD_TIPMOD := "          "
	Dbskip()
Return Inclui := .T.
