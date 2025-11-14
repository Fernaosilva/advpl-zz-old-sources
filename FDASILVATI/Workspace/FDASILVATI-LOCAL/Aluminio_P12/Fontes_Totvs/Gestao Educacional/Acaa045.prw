#INCLUDE "acaa045.ch"
#Include "PROTHEUS.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACAA045  º Autor ³	Carlos Queiroz   º Data ³  30/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de cadastro de Unidade X Municipio onde o usuario   º±±
±±º          ³ relacionara todos os municipios que pertencem a uma deter- º±±
±±º          ³ minada unidade. Este municio pode pertencer a 2 ou mais    º±±
±±º          ³ unidades e esse relacionamento serah utilizado no Cadastro º±±
±±º          ³ de Processo Seletivo para identificar se o Municipio infor-º±±
±±º          ³ mado no Processo Seletivo de Convenio-Prefeitura pertence aº±±
±±º          ³ Unidade.													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Processo Seletivo                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA045()

Private aRotina := {{ STR0005     ,"AxPesqui",  0 , 1},; //"Pesquisar" 
{ STR0006    ,"ACA045INC", 0 , 2},; //"Visualizar" 
{ STR0007    ,"ACA045INC", 0 , 3},; //"Incluir" 
{ STR0008    ,"ACA045INC", 0 , 4 },; //"Alterar" 
{ STR0009    ,"ACA045INC", 0 , 5 },;//} //"Excluir" 
{ STR0001 ,"ACA045INC",0,  6 }} //"Duplicar" 

Private cCadastro := OEMTOANSI(STR0010) //"Cadastro de Unidade X Municípios " 

mBrowse(6, 1,22,75,"JGQ",,,,,,)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACA045INCº Autor ³	Carlos Queiroz   º Data ³  31/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de inclusao no cadastro de Unidade X Municipio      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Processo Seletivo                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA045INC(cALias, nReg, nOpc)

LOCAL aPosObj :={}
Local nField  := 0
Local aAcho := {}
Local nX    := 0
Local oEnc

Local oMainWnd
Local oDlg
Local oMsMGet

Local aSize		:= MsAdvSize(, .F., 430 )

Local aInfo		:= {}
Local aObjects	:= {}
//Local aButtons	:= {}
Local cCadastro := STR0002 //"Cadastro de Unidades X Municípios"
Local aColsReg:= {}

Local nA := 0
Local nUsado    := 0

Local cUnidJGR

Private aHeader := {}
Private aCols   := {}
Private cMascara := ""
Private oGetDados
Private aTela[0][0], aGets[0]
Private nOpcx	  := nopc
Private lWhen   := nOpcx = 3 .Or. nOpcx = 4 .Or. nOpcx = 6

If nOpc == 4 .Or. nOpc == 5 // Alterar e Excluir
	// -- Se a rotina de Unidade X Municipio estiver sendo executada por outro
	// -- usuario o sistema nao efetua Alteraracao e Exclusao
	If !SoftLock(cAlias) // bloqueia o registro nas rotinas de alteracao e exclusao
		Return
	Endif
EndIf

RegToMemory( "JGQ", .T., .F. )

aHeader := {}
aCols   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Array aHeader.                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("JGR")
While !Eof() .And. SX3->X3_ARQUIVO == "JGR"

	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. SX3->X3_CAMPO <> "JGR_UNIDAD"
		Aadd(aHeader, {   AllTrim(X3Titulo()),;
		SX3->X3_CAMPO,;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,;
		SX3->X3_VALID,;
		SX3->X3_USADO,;
		SX3->X3_TIPO,;
		SX3->X3_ARQUIVO,;
		SX3->X3_CONTEXT } )
		nUsado++
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo

dbSelectArea('JGR')
dbSetOrder( 1 )

IF !EMPTY(aHeader) .AND. nOpc == 3
	if Ac045LinOk()
		Aadd( aCols, Array( Len( aHeader ) + 1 ) )
	endif
	For nA := 1 To Len(aHeader)
		If	aHeader[nA,10] != "V" 
			aCols[Len( aCols ), nA] := CriaVar( aHeader[nA,2] )
		EndIf
	Next nA
	aCols[Len( aCols ),Len( aHeader ) + 1] :=.F.
ENDIF

If nOpcx <> 3
	dbSelectArea('JGR')
	dbSetOrder( 1 )
	if DBSeek( xFilial("JGR") + JGQ->JGQ_UNIDAD ) 
		cUnidJGR := JGQ->JGQ_UNIDAD
		
		While !Eof()
			IF cUnidJGR == JGR->JGR_UNIDAD
				Aadd( aCols, Array( Len( aHeader ) + 1 ) )
				For nA := 1 To Len( aHeader )
					If	aHeader[nA,10] != "V"
						aCols[Len( aCols ), nA] := FieldGet( FieldPos( aHeader[nA,2] ) )
					EndIf
					
					If aHeader[nA,10] == "V" .and. aHeader[nA][2] == "JGR_NOMCID"
						aCols[Len( aCols ), nA] := Posicione("JEN",1,xFilial("JEN")+JGR->JGR_CODCID,"JEN_CIDADE")
					EndIf
					
					If aHeader[nA,10] == "V" .and. aHeader[nA][2] == "JGR_ESTADO"
						aCols[Len( aCols ), nA] := Posicione("JEN",1,xFilial("JEN")+JGR->JGR_CODCID,"JEN_ESTADO")
					EndIf
					
				Next nA
				aCols[Len( aCols ),Len( aHeader ) + 1] :=.F.
				
				if JGR->JGR_UNIDAD == JGQ->JGQ_UNIDAD
					cUnidJGR := JGR->JGR_UNIDAD
					dbSkip()
				else
					dbGOTOP()
					exit
				endif
			ELSE
				EXIT
			ENDIF
		EndDo
	endif
ENDIF

Aadd(aObjects,{100,057,.T.,.T.,.F.}) // Indica dimensoes x e y e indica que redimensiona x e y e assume que retorno sera em linha final coluna final (.F.)
Aadd(aObjects,{100,200,.T.,.T.,.F.}) // Indica dimensoes x e y e indica que redimensiona x e y

aSize:=MsAdvSize()
aInfo:={aSize[1],aSize[2],aSize[3],aSize[4],3,3}
aPosObj:=MsObjSize(aInfo,aObjects,.T.)


nReg:=1

If nOpcx == 3
	aCols[1][1] := '01'
EndIf


If nOpcx == 4
	M->JGQ_UNIDAD := JGQ->JGQ_UNIDAD
EndIf

If nOpcx <> 3 .and. nOpcx <> 6
	M->JGQ_DUNID := Posicione("JA3",1,xFilial("JA3")+JGQ->JGQ_UNIDAD,"JA3_DESLOC")
EndIf

If nOpcx == 6
	nOpcx  := 3
	Inclui := .T.
EndIf

DEFINE MSDIALOG oDlg TITLE OemToAnsi(cCadastro) From aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL
@ 015,003 TO 215,503 LABEL STR0003 OF oDlg PIXEL //"Unidade X Município"
@ 063,003 TO 215,503 LABEL STR0004 OF oDlg PIXEL //"Itens Unidade X Município"

oEnc := MsMGet():New("JGQ", nReg, nOpcx,,,,,aPosObj[1] ,,,,,,oDlg   ,,,,,,.T.)

oGetDados:= MSGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,"Ac045LinOk()","Ac045TudOk()","+JGR_ITEM",lWhen,,,,,"Allwaystrue()")

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||If(Obrigatorio(aGets, aTela) .And. oGetDados:TudoOk(),(nOpc:=1,oDlg:End()),nOpc:=0)},{||nOpc:=0,oDlg:End()})
if nOpcx == 5
	ACA045EXC()
endif    

(cAlias)->( msUnlock() )

return(.t.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ac045LinOk ³ Autor ³ Carlos Queiroz       ³ Data ³31.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Nao permite repetir a condicao na getdados.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac045LinOk()
Local lRet	:= .T.
Local cCodAtu
Local cCodAnt
Local ncpo1
Local ncpo2
Local ncpo3
Local ncpo4
Local ncpo5

dbSelectArea("JGR")
dbsetOrder(1)
For ncpo1 := 1 To Len(aHeader)
	For ncpo2 := 1 to Len(acols)
		If Trim(aHeader[ncpo1][2]) == "JGR_CODCID"
			cCodAtu := aCols[ncpo2][ncpo1]
		EndIf
	next
next


ncpo5 := ncpo2-1
For ncpo3 := 1 To Len(aHeader)
	For ncpo4 := 1 to ncpo5
		If Trim(aHeader[ncpo3][2]) == "JGR_CODCID"
			If !GDDeleted(ncpo4) .and. acols[ncpo5,len(aheader)+1] == .f.
				cCodAnt := aCols[ncpo4][ncpo3]
				
				if cCodAtu == cCodAnt .and. ncpo5 <> ncpo4
				
					msgalert(STR0011+alltrim(cCodAtu)+STR0012,STR0013) //"Código do município "###" já existe neste cadastramento, favor alterar o conteúdo do registro ou deletar o item incoerente!!!"###"Duplicidade de Municípios!!!"
					//				acols[ncpo2-1,len(aheader)+1] := .t.  // deleta a linha duplicada
					ncpo4 := ncpo5
					ncpo3 := Len(aHeader)-1
					lRet := .f.
				endif
				
			EndIf
		EndIf
	next
next


Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac045TudOk³ Autor ³ Carlos Queiroz       ³ Data ³31.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao do parametro TudoOK na GetDados.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac045TudOk()
Local lRet	:= .T.
Local cCodAtu
Local cCodAnt
Local ncpo1
Local ncpo2
Local ncpo3
Local ncpo4
Local ncpo5

If empty(M->JGQ_UNIDAD)
	msgalert(STR0014,STR0015) //"Digitar o código da unidade!!!"###"Campo Obrigatório!!!"
	lRet := .f.
EndIf

dbSelectArea("JGR")
dbsetOrder(1)
For ncpo1 := 1 To Len(aHeader)
	For ncpo2 := Len(acols) to 1 step -1
		If Trim(aHeader[ncpo1][2]) == "JGR_CODCID" .and. acols[ncpo2,len(aheader)+1] == .f.
			cCodAtu := aCols[ncpo2][ncpo1]
			ncpo5 := ncpo2-1
			
			For ncpo3 := 1 To Len(aHeader)
				For ncpo4 := ncpo5 to 1 step -1
					If Trim(aHeader[ncpo3][2]) == "JGR_CODCID"
						If acols[ncpo4,len(aheader)+1] == .f.//GDDeleted(ncpo4) .and. acols[ncpo5,len(aheader)+1] == .f.
							cCodAnt := aCols[ncpo4][ncpo3]
							
							if cCodAtu == cCodAnt .and. (ncpo5+1) <> ncpo4
								msgalert(STR0016+alltrim(cCodAtu)+STR0012,STR0013) //"Código do município no ítem "###" já existe neste cadastramento, favor alterar o conteúdo do registro ou deletar o item incoerente!!!"###"Duplicidade de Municípios!!!"
								//				acols[ncpo2-1,len(aheader)+1] := .t.  // deleta a linha duplicada
								ncpo4 := 1
								ncpo3 := Len(aHeader)
								ncpo2 := 1
								ncpo1 := Len(aHeader)
								lRet := .f.
								
							endif
						EndIf
					EndIf
				next
			next
		EndIf
	next
next
if lret == .t.
	if nOpcx == 5
		ACA045EXC()
	endif
	AC045Grava()
endif

Return(lRet)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC045Grava ³ Autor ³ Carlos Queiroz        ³ Data ³ 20/04/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao referentes as tabelas  JGQ E JGR. 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³										    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 											                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA045  													³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³         ATUALIZACOES INCLUINDO AS CONDICOES DE PAGAMENTO.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador   ³ Data   ³   Motivo da Atualizacao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³				 ³ 		  ³  											    ³±±
±±³              ³        ³ 								                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Function AC045Grava()

Local lRet       := .T.	// Conteudo de retorno

Local nInd       := 0	// Indexador de laco For/Next

If nOpcx == 4
	ACA045EXC()
EndIf

dbSelectArea("JGQ")		// Script do Requerimento
dbSetOrder(1)   		// Ordem: Codigo do Tipo + Versao + Sequencia

RecLock( "JGQ", .T. )


JGQ->JGQ_FILIAL := xFilial("JGQ")
JGQ->JGQ_UNIDAD := M->JGQ_UNIDAD

msunlock()

For nInd := 1 To Len(aCols)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclui se a linha do aCols nao estiver deletada e estiver com a pergunta ³
	//³preenchida.                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nCto := 1
	If !GDDeleted(nInd)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclusao de registros e atualizacao de campos chaves ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("JGR",.T.)
		JGR->JGR_FILIAL := xFilial("JGR")
		JGR->JGR_UNIDAD := M->JGQ_UNIDAD
		JGR->JGR_ITEM   := M->aCols[nInd][nCto]
		JGR->JGR_CODCID := M->aCols[nInd][nCto+1]
		//		JGR->JGR_NOMCID := M->aCols[nInd][nCto+2]
		//  	JGR->JGR_ESTADO := M->aCols[nInd][nCto+3]
		
	EndIf
	
Next nInd
MsUnLock()

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACA045EXCº Autor ³	Carlos Queiroz   º Data ³  20/04/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de exclusao no cadastro de Unidade X Municipio      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Processo Seletivo                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACA045EXC()

local lRet := .f.
local cUnidJGQ


dbSelectArea("JGR")		// Script do Requerimento
dbSetOrder(1)
If	DBSeek( xFilial("JGR") + JGQ->JGQ_UNIDAD )
	cUnidJGQ := JGQ->JGQ_UNIDAD
	While !Eof() .and. cUnidJGQ == JGR->JGR_UNIDAD
		RecLock("JGR",.F.)
		DbDelete()
		if JGR->JGR_UNIDAD == JGQ->JGQ_UNIDAD
			cUnidJGQ := JGR->JGR_UNIDAD
			dbSkip()
		else
			exit
		endif
		
	EndDo
	MsUnLock()
	
	
EndIf

dbSelectArea("JGQ")		// Script do Requerimento
dbSetOrder(1)
If	DBSeek( xFilial("JGQ") + JGQ->JGQ_UNIDAD )
	RecLock("JGQ",.F.)
	DbDelete()
	MsUnLock()
	lRet := .t.
EndIf

return(lRet)
