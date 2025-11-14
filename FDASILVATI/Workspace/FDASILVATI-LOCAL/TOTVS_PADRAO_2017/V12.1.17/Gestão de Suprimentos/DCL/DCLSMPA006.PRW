#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} DCLSMPA006()
Descricao ³ Edicao da tabela LX5 - Tabela 10-> Fis-quim nao Mensuraveis
Adaptação da função TSMPA006
@author Itamar Oliveira
@since 30/11/2004
@version 1.0
/*/
//-------------------------------------------------------------------
Function DCLSMPA006()
Local nQ			:= 0
Local nCon			:= 0
Local nFiliais	:= 0

SetPrvt("NOPCX,CTABELA,AFILIAIS,CEMPRESA,NREGSM0,AHEADER")
SetPrvt("NUSADO,X5_FILIAL,X5_TABELA,X5_CHAVE,X5_DESCRI,CCHAVE")
SetPrvt("CDESCRI,ACOLS,NQ,NLINGETD,CTITULO,AC")
SetPrvt("AR,ACGD,CLINHAOK,CTUDOOK,N,NFILIAIS")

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


nOpcx   := 3      //Adcionado o valor "3" na Variavel para 
                  //permitir a edicao do conteudo
cTabela := "HE"  // Tabela 10 Caracteristicas Fisico-Quimicas nao Mensuraveis ANP

//+--------------------------------------------------------------+
//¦ Montando aHeader                                             ¦
//+--------------------------------------------------------------+

DbSelectArea("SM0")
DbSetOrder(1)

If Sx2->(DbSeek("SX5")) .And. FWModeAccess("SX5",3) == "E"
	aFiliais := { }
	cEmpresa := SM0->M0_CODIGO
	nRegSM0  := Recno()
	DbGoTop()
	While ! Eof()
		If cEmpresa == SM0->M0_CODIGO
			AADD(aFiliais, SM0->M0_CODFIL)
		Endif
		DbSkip()
	EndDo
	DbGoTo(nRegSM0)
Else
	aFiliais := { xFilial() }
Endif

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("SX5")

aHeader := {}
nUsado  := 0

While !Eof() .And. (X3_ARQUIVO == "SX5")
	If X3Uso(X3_USADO) .AND. cNivel >= X3_NIVEL
		If AllTrim(X3_CAMPO) $ "X5_DESCRI*X5_CHAVE"
			nUsado := nUsado + 1
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE, X3_TAMANHO, X3_DECIMAL,;
			"!Empty(M->" + AllTrim(X3_CAMPO) + ")", X3_USADO  , X3_TIPO,;
			X3_ARQUIVO, X3_CONTEXTO })
		EndIf
	Endif
	dbSkip()
End

dbSelectArea("SX5")
dbSetOrder(1)

dbSeek(xFilial() + "00" + cTabela)

//+--------------------------------------------------------------+
//¦ Variaveis do Cabecalho do Modelo 2                           ¦
//+--------------------------------------------------------------+
cChave  := AllTrim(SX5->X5_CHAVE)
cDescri := Substr(SX5->X5_DESCRI, 1, 35)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona os itens da tabela conforme a filial corrente      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSeek(xFilial() + cTabela)

//+--------------------------------------------------------------+
//¦ Montando aCols                                               ¦
//+--------------------------------------------------------------+
aCols    := {}

While !Eof() .And. SX5->X5_FILIAL == xFilial() .And. SX5->X5_TABELA == cTabela
	Aadd(aCols, Array(nUsado+1))
	For nQ :=1 To nUsado
		aCols[Len(aCols),nQ] := FieldGet(FieldPos(aHeader[nQ,2]))
	Next
	aCols[Len(aCols),nUsado + 1] := .F.
	dbSkip()
EndDo

If Len(aCols) == 0
	AADD(aCols,Array(nUsado+1))
	For nQ := 1 To nUsado
		aCols[Len(aCols),nQ] := CriaVar(FieldName(FieldPos(aHeader[nQ,2])))
	Next
	aCols[Len(aCols),nUsado+1] := .F.
EndIf

//+--------------------------------------------------------------+
//¦ Variaveis do Rodape do Modelo 2                              ¦
//+--------------------------------------------------------------+
nLinGetD :=0

//+--------------------------------------------------------------+
//¦ Titulo da Janela                                             ¦
//+--------------------------------------------------------------+
cTitulo := cDescri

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

#IFDEF WINDOWS
	AADD(aC, {"cChave" , {20,05}, "Tabela ", "@!", " ", "", .F.})
	AADD(aC, {"cDescri", {20,50}, " "      , "@!", " ", "", .F.})
#ELSE
	AADD(aC, {"cChave" , {5,15} , "Tabela ", "@!", " ", "", .F.})
	AADD(aC, {"cDescri", {5,50} , " "      , "@!", " ", "", .F.})
#ENDIF


aR := {}

//+--------------------------------------------------------------+
//¦ Array com coordenadas da GetDados no modelo2                 ¦
//+--------------------------------------------------------------+
#IFDEF WINDOWS
	aCGD := {44,5,118,315}
#ELSE
	aCGD := {10,04,15,73}
#ENDIF


//+--------------------------------------------------------------+
//¦ Validacoes na GetDados da Modelo 2                           ¦
//+--------------------------------------------------------------+
cLinhaOk := "(!Empty(aCols[n,2]) .Or. aCols[n,3])"
cTudoOk  := "AllwaysTrue()"

//+--------------------------------------------------------------+
//¦ Chamada da Modelo2                                           ¦
//+--------------------------------------------------------------+
// Se Modelo2() retornou .t., confirmou, caso contrario cancelou
// No Windows existe a funcao de apoio CallMOd2Obj() que retorna o
// objeto Getdados Corrente

N:=1
If Modelo2(cTitulo, aC, aR, aCGD, nOpcx, cLinhaOk, cTudoOk,,,,9999)
	For nCon := 1 To Len(aCols)
		If aCols[nCon, Len(aHeader) + 1] // Ultima posicao de cada elemento aCols
			// Determina se o registro foi excluido ou nao
			For nFiliais := 1 TO Len(aFiliais) // Quantas filiais existirem
				If dbSeek(aFiliais[nFiliais] + cTabela + aCols[nCon, 1])
					aArea:=GetArea()
					DbSelectArea("AI0")
					AI0->(DbSetOrder(5))//AI0_FILIAL+AI0_PAISI
					If DbSeek(xFilial() + AllTrim(aCols[nCon,1]))
						cMens:="O codigo do pais " + AllTrim(aCols[nCon,1]) + " nao pode ser excluido por estar "
						cMens:=cMens+"relacionado com o cadastro de clientes."
						Alert(cMens)
						RestArea(aArea)
					Else
						DbSelectArea("D30")
						D30->(DbSetOrder(6))//D30_FILIAL+D30_PAISIM
						If DbSeek(xFilial() + AllTrim(aCols[nCon,1]))
							cMens:="O codigo do pais " + AllTrim(aCols[nCon,1]) + " nao pode ser excluido por estar "
							cMens:=cMens+"relacionado com o cadastro de fornecedores."
							Alert(cMens)
							RestArea(aArea)
						Else					
							RestArea(aArea)
							RecLock("SX5",.F.,.T.)
							dbDelete()
						EndIf
					EndIf
				EndIf
			Next
		Else
			If ! Empty(aCols[nCon, 1]) // Caso a chave esteja em branco nao GRAVO
				For nFiliais := 1 TO Len(aFiliais) // Quantas filiais existirem
					If dbSeek(aFiliais[nFiliais] + cTabela + aCols[nCon,1])
						If aCols[nCon, 2] != SX5->X5_DESCRI
							RecLock("SX5",.F.)
							Replace X5_DESCRI with aCols[nCon,2]
						EndIf
					Else
						RecLock("SX5",.T.)
						Replace X5_FILIAL with aFiliais[nFiliais]
						Replace X5_TABELA with cTabela
						Replace X5_CHAVE  with aCols[nCon,1]
						Replace X5_DESCRI with aCols[nCon,2]
					EndIf
					MsUnlock()
				Next
			Endif
		Endif
	Next
	DbCommitAll()
Endif


Return