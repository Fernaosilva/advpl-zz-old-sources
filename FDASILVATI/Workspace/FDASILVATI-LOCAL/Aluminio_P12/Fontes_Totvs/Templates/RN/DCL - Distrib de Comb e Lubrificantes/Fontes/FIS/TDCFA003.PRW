/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TDCFA003 ³ Autor ³ Antonio Codeiro       ³ Data ³JULHO/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Edicao da tabela LX5 - Tabela 17/18/16/19                  ³±±
±±³          ³ 17 - Grupo de Tributacao para produtos                     ³±±
±±³          ³ 18 - Grupo de Tributacao para Clientes                     ³±±
±±³          ³ 16 - Tipo de Destino                                       ³±±
±±³          ³ 19 - Tipo de Operacao                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Template Combustiveis Veiculos                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

#include "rwmake.ch"       
Template Function TDCFA003()    
Local cTabSX5 	:= ""
Local I			:= 0
Local J			:= 0
Local nQ		:= 0
Local nIO		:= 0
Local nFiliais	:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("NOPCX,CTABELA,AFILIAIS,CEMPRESA,NREGSM0,AHEADER")
SetPrvt("NUSADO,LX5_FILIAL,LX5_TABELA,LX5_CHAVE,LX5_DESCRI,CCHAVE")
SetPrvt("CDESCRI,ACOLS,NQ,NLINGETD,CTITULO,AC")
SetPrvt("AR,ACGD,CLINHAOK,CTUDOOK,N,NFILIAIS")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

#IFDEF PROTHEUS
   SetPrvt("NOPCX,NUSADO,AHEADER,ACOLS,CCHAVE,CDESCRI")
   SetPrvt("NLINGETD,CTITULO,AC,AR,ACGD,CLINHAOK,CTUDOOK,AFILIAIS,CEMPRESA,NREGSM0") 
#ENDIF

//+--------------------------------------------------------------+
//| Opcao de acesso para o Modelo 2                              |
//+--------------------------------------------------------------+
// 3,4 Permitem alterar getdados e incluir linhas
// 6 So permite alterar getdados e nao incluir linhas
// Qualquer outro numero so visualiza
CHKTEMPLATE("DCLFIS")


_cPerg:= PadR("CFA003",Len(SX1->X1_GRUPO))
_aRegs:={} 

aAdd(_aRegs,{_cPerg,"01","Informar Tabela ?","","","mv_ch1","N",01,0,0,"C","","mv_par01","Grupo Trib. Produto","","","","","Grupo Trib. Clientes","","","","","Tabela Destino","","","","","Tabela de Operacoes","","","","","","","","","","",""})

For i:=1 to Len(_aRegs)
    If ! SX1->(dbSeek(_cPerg+_aRegs[i,2]))
        RecLock("SX1",.T.)
        For j:=1 to FCount()
            If j <= Len(_aRegs[i])
                FieldPut(j,_aRegs[i,j])
            Endif
        Next
        MsUnlock()
    Endif
Next

IF ! PERGUNTE(_cPerg,.T.)
	RETURN
ENDIF
cTitulo:=""
nOpcx   := 3
IF MV_PAR01 == 1
   cTabela := "17"  // Tabela 17 - Grupo de Tributacao de produtos
   cTitulo := "Grupo de Tributacao de Produtos"
   cTabSX5 := "I7"
ELSEIF MV_PAR01 == 2
   cTabela := "18"  // Tabela 18 - Grupo de Tributacao de Clientes
   cTitulo := "Grupo de Tributacao de Clientes"
   cTabSX5 := "I8"
ELSEIF MV_PAR01 == 3
   cTabela := "16"  // Tabela 16 - Tabela de Destino
   cTitulo := "Tabela de Destino"
   cTabSX5 := "I9"
ELSE
   cTabela := "19"  // Tabela 19 - Tabela de Operacoes
   cTitulo :="Tabela de Operacoes"
   cTabSX5 := "I0"
ENDIF

//+-----------------------------------------------------------------------------+
//| Verificando se existe a tabela no LX5, senão, fazer a cópia do SX5 para LX5 |                                            |
//+-----------------------------------------------------------------------------+

	If ! LX5->(DbSeek(xFilial() + cTabela))
		If SX5->(DbSeek(xFilial() + cTabSX5))
			Do While xFilial("LX5") + cTabSX5 == SX5->X5_FILIAL + SX5->X5_TABELA
			dbSelectArea("LX5")
			dbSetOrder(1)
				RecLock("LX5",.T.)
				LX5->LX5_FILIAL := SX5->X5_FILIAL
				LX5->LX5_TABELA := cTabela
				LX5->LX5_CHAVE  := SX5->X5_CHAVE
				LX5->LX5_DESCRI := SX5->X5_DESCRI
				LX5->LX5_DESCSP := SX5->X5_DESCSPA
				LX5->LX5_DESCEN := SX5->X5_DESCENG
				MsUnLock()			
				SX5->(DbSkip())                                              	
			EndDo
		Endif
	Endif

//+--------------------------------------------------------------+
//| Montando aHeader                                             |
//+--------------------------------------------------------------+

DbSelectArea("SM0")
DbSetOrder(1)

If SX2->(DbSeek("LX5")) .And. SX2->X2_MODO == "E"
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
dbSeek("LX5")

aHeader := {} 
nUsado  := 0
//alterado o tamanho do codigo de 03 posicoes para as tabelas 17, 18, 16 e 19
While !Eof() .And. (X3_ARQUIVO == "LX5")
	If X3Uso(X3_USADO) .AND. cNivel >= X3_NIVEL 
		If AllTrim(X3_CAMPO) $ "LX5_DESCRI*LX5_CHAVE"
			nUsado := nUsado + 1
			AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, Iif("LX5_CHAVE"$X3_CAMPO,"!!!",X3_PICTURE), X3_TAMANHO, X3_DECIMAL,;
					      Iif("LX5_CHAVE"$X3_CAMPO,"Len(AllTrim(M->" + AllTrim(X3_CAMPO) + "))==3",X3_VALID), X3_USADO  , X3_TIPO,;
						  X3_ARQUIVO, X3_CONTEXTO }) 
												  
												  
/*Aadd(aHeader,{Trim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,			;
	SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,	;
	SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO,SX3->X3_WHEN,		;
	SX3->X3_VISUAL,	SX3->X3_VLDUSER, SX3->X3_PICTVAR,SX3->X3_OBRIGAT			})*/

		EndIf
   Endif
	dbSkip()
End

dbSelectArea("LX5")
dbSetOrder(1)

If ! dbSeek(xFilial() + "00" + cTabela)
	RecLock("LX5", .T.)
	LX5_FILIAL := xFilial()
	LX5_TABELA := "00"   
	LX5_CHAVE  := cTabela
	LX5_DESCRI := cTitulo
	MsUnLock()
EndIf

//+--------------------------------------------------------------+
//¦ Variaveis do Cabecalho do Modelo 2                           ¦
//+--------------------------------------------------------------+

cChave  := AllTrim(LX5->LX5_CHAVE)
cDescri := Substr(LX5->LX5_DESCRI, 1, 35)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona os itens da tabela conforme a filial corrente      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSeek(xFilial() + cTabela)

//+--------------------------------------------------------------+
//¦ Montando aCols                                               ¦
//+--------------------------------------------------------------+

aCols    := {}

While !Eof() .And. LX5->LX5_FILIAL == xFilial() .And. LX5->LX5_TABELA == cTabela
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

AADD(aC, {"cChave" , {20,05}, "Tabela ", "@!", " ", "", .F.})
AADD(aC, {"cDescri", {20,50}, " "      , "@!", " ", "", .F.})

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

//+--------------------------------------------------------------+
//¦ Array com coordenadas da GetDados no modelo2                 ¦
//+--------------------------------------------------------------+
   aCGD := {44,5,118,315}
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
If Modelo2(cTitulo, aC, aR, aCGD, nOpcx, cLinhaOk, cTudoOk)
	For nIO := 1 To Len(aCols)
		If aCols[nIO, Len(aHeader) + 1] // Ultima posicao de cada elemento aCols
						    // Determina se o registro foi excluido ou nao
			For nFiliais := 1 TO Len(aFiliais) // Quantas filiais existirem
				If dbSeek(aFiliais[nFiliais] + cTabela + aCols[nIO, 1])
					RecLock("LX5",.F.,.T.)
					dbDelete()
				EndIf
			Next
		Else                                                    
			If ! Empty(aCols[nIO, 1]) // Caso a chave esteja em branco nao GRAVO
				For nFiliais := 1 TO Len(aFiliais) // Quantas filiais existirem
					If dbSeek(aFiliais[nFiliais] + cTabela + aCols[nIO,1])
						If aCols[nIO, 2] != LX5->LX5_DESCRI
							RecLock("LX5",.F.)
							Replace LX5_DESCRI with aCols[nIO,2]
						EndIf
		Else
						RecLock("LX5",.T.)
		      Replace LX5_FILIAL with aFiliais[nFiliais]
						Replace LX5_TABELA with cTabela                                                                     
						Replace LX5_CHAVE  with aCols[nIO,1]
						Replace LX5_DESCRI with aCols[nIO,2]
					EndIf                   
					MsUnlock()              
				Next
			Endif                           
		Endif                   
	Next
	DbCommitAll()
Endif

Return
