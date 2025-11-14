// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 16     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#include "OFIXX003.ch"
#include "Protheus.ch"

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    | OFIXX003   | Autor |  Luis Delorme         | Data | 20/05/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Liberacao de Venda                                           |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Oficina / AutoPecas                                          |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OFIXX003(cAlias,nReg,nOpc)
Local nCntFor
Local aObjects 	:= {}
Local aObjects1	:= {}
Local aObjects2	:= {}
Local aSizeAut	:= MsAdvSize(.t.)
// Variaveis da Enchoice
Local aCpos := {}
Local nModelo := 3
Local cTudoOk := ".t."
Local lF3 := .f.
Local lMemoria := .t.
Local lColumn := .f.
Local cATela := ""
Local lNoFolder := .t.
Local lProperty := .f.

Local _ni := 0
Local i := 0 

Private aCpoEncS := {}
Private oOk := LoadBitmap( GetResources(), "LBOK" )
Private oNo := LoadBitmap( GetResources(), "LBNO" )
Private aMemos   := {{"VS6_OBSMEM","VS6_OBSERV"}}
Private lProcessa := .t.
//Private aNewBot := {}                                          //BOBY FNC-17983 - 17/08/10
Private cTipLib := "1"                                          // boby  (pecas)
Private aNewBot := {{"PRECO", { ||FS_OX03RGER() } ,STR0028}}   // boby

Private nPosRecP := 0 //para ser utilizado na função RetbLine (posicionando na tabela VS7)
Private nPosRecS := 0 //para ser utilizado na função RetbLine (posicionando na tabela VS7)


For i:=1 to Len(aNewBot)                                        // boby
	Private cFunc&(alltrim(Str(i))) := aNewBot[i,2]            // boby
Next                                                            // boby

Private lTemPedPec := .t.
Private lTemPedSrv := .t.

If ExistBlock("OX003PRIM") // Ponto de Entrada para criacao de Botao na Enchoicebar
	if !ExecBlock("OX003PRIM",.f.,.f.,{cAlias,nReg,nOpc})
		Return .f.
	else
		// Toda a tratativa fica, então, a cargo do programa OX003PRIM. Nenhuma liberação ou avanço de fase será 
		// realizado pelo programa padrão (OX003LIB). Realizado para o projeto SHARK em 06/11/09. (Luis Delorme)
		return .t.
	Endif
Endif
//
If ExistBlock("PEOX003BTN") // Ponto de Entrada para criacao de Botao na Enchoicebar
	ExecBlock("PEOX003BTN")
Endif
//################################################################
//# Especifica o espacamento entre os objetos principais da tela #
//################################################################
// Tela Superior - Enchoice do VS1 - Tamanho vertical fixo
AAdd( aObjects, { 0,	160, .T., .F. } )
// Tela Dois - Folder (Pecas) - Tamanho vertical VARIAVEL
AAdd( aObjects, { 0,	20, .T., .T. } )
// Tela Tres - Folder (Servicos) - Tamanho vertical VARIAVEL
AAdd( aObjects, { 0,	20, .T., .T. } )
//
aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ],aSizeAut[ 3 ] ,aSizeAut[ 4 ], 3, 3 }// Tamanho total da tela
aPosObj := MsObjSize( aInfo, aObjects ) // Monta objetos conforme especificacoes
//###############################################
//# Cria variaveis M->????? da Enchoice do VS6  #
//###############################################
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("VS6")
//
aCpoEncS  := {} 	// ARRAY DE CAMPOS DA ENCHOICE
aCpos  := {} 		// ARRAY DE CAMPOS DA ENCHOICE NAO EDITAVEIS
//
cVS6nEdit := ""
cVS6nMostra := ""
//
While !Eof().and.(x3_arquivo=="VS6")
	If X3USO(x3_usado).and.cNivel>=x3_nivel .and. !(Alltrim(x3_campo)+"," $ cVS6nMostra)
		AADD(acpoEncS,x3_campo)
		if x3_campo != "VS6_OBSERV"
			aAdd(aCpos,"VS6_OBSERV")
		endif
	EndIf
	If x3_context == "V"
		&("M->"+x3_campo):= CriaVar(x3_campo)
	Else
		&("M->"+x3_campo):= &("VS6->"+x3_campo)
	EndIf
	DbSkip()
Enddo
//###################################################################
//# Cria variaveis de memoria, aHeader e aCols da GetDados de Pecas #
//###################################################################
// Campos que aparecerao na aCols de Pecas (caso estejam sendo usados e exista nivel para tal)
cVS7nMostra := ""
//
nUsadoP:=1
nUsadoS:=1
//
aHeaderP:= {""}
aTitulo := {""}
aSizes  := {1}
aLines  := {"IIF(aColsP[oLbItens:nAt,1],oOk,oNo)"}


DBSelectArea("SX3")
DBSeek("VS7")
cVS7nMostra = "VS7_NUMIDE,VS7_SEQUEN,VS7_TIPAUT,VS7_GRUSER,VS7_CODSER,VS7_TIPSER,VS7_ITELIB,"
While !Eof().And.(x3_arquivo=="VS7")
	If  X3USO(x3_usado) .And. cNivel>=x3_nivel .and. !(Alltrim(x3_campo)+"," $ cVS7nMostra)
		nUsadoP:=nUsadoP+1
		if x3_context != "V"
			Aadd(aHeaderP,SX3->X3_CAMPO )
			aAdd(aLines,"Transform(aColsP[oLbItens:nAt,"+Alltrim(STR(nUsadoP))+"],'"+Alltrim(SX3->X3_PICTURE)+"')")
		else
			Aadd(aHeaderP,SX3->X3_RELACAO )
			aAdd(aLines,SX3->X3_RELACAO)
		endif
		Aadd(aTitulo,RetTitle(SX3->X3_CAMPO))
		Aadd(aSizes,(TamSX3(SX3->X3_CAMPO)[1]+TamSX3(SX3->X3_CAMPO)[2]) * 3)
	EndIf
	DbSkip()
EndDo

Aadd(aHeaderP,"VS7->(RecNo())")
nUsadoP:=nUsadoP+1
nPosRecP := Len(aHeaderP) // para ser utilizado na função RetbLine (posicionando na tabela VS7)


aColsP:={}
DbSelectArea("VS7")
DbSetOrder(1)
DbSeek(xFilial()+M->VS6_NUMIDE)
While !eof() .and. M->VS6_NUMIDE == VS7_NUMIDE .and. xFilial("VS7") == VS7_FILIAL
	If VS7_TIPAUT == "1"
			aTemp := {.t.}
		for nCntFor = 2 to Len(aHeaderP)
			aAdd(aTemp,&(aHeaderP[nCntFor]))
		next
		aAdd(aColsP,aTemp)
		If nOpc == 2
			aColsP[Len(aColsP),1] := if(VS7_ITELIB=="S",.t.,.f.)
		Endif
	Endif
	DbSkip()
EndDo

If Len(aColsP) == 0
	aColsP:={Array(nUsadoP+1)}
	aColsP[1,1]:=.F.
	aColsP[1,nUsadoP+1]:=.F.
	For _ni:=2 to nUsadoP
		aColsP[1,_ni] := IIf(_ni<>nPosRecP,CriaVar(aHeaderP[_ni]),0)
	Next
	lTemPedPec := .f.
Endif


///////////
//#####################################################################
//# Cria variaveis de memoria, aHeader e aCols da GetDados de Servicos#
//#####################################################################
// Campos que aparecerao na aCols de Pecas (caso estejam sendo usados e exista nivel para tal)
cVS7nMostra := ""
//
nUsadoS:=1
//
aHeadS  := {""}
aTituloS:= {""}
aSizesS := {1}
aLinesS := {"IIF(aColsS[oLbItensS:nAt,1],oOk,oNo)"}
DBSelectArea("SX3")
DBSeek("VS7")
cVS7nMostra = "VS7_NUMIDE,VS7_SEQUEN,VS7_TIPAUT,VS7_GRUITE,VS7_CODITE,VS7_ITELIB,VS7_MARLUC,VS7_MARPER,VS7_DESITE,"
While !Eof().And.(x3_arquivo=="VS7")
	If  X3USO(x3_usado) .And. cNivel>=x3_nivel .and. !(Alltrim(x3_campo)+"," $ cVS7nMostra)
		nUsadoS:=nUsadoS+1
		if x3_context != "V"
			Aadd(aHeadS,SX3->X3_CAMPO )
			aAdd(aLinesS,"Transform(aColsS[oLbItensS:nAt,"+Alltrim(STR(nUsadoS))+"],'"+Alltrim(SX3->X3_PICTURE)+"')")
		else
			Aadd(aHeadS,SX3->X3_RELACAO )
			aAdd(aLinesS,SX3->X3_RELACAO)
		endif
		Aadd(aTituloS,RetTitle(SX3->X3_CAMPO))
		Aadd(aSizesS,(TamSX3(SX3->X3_CAMPO)[1]+TamSX3(SX3->X3_CAMPO)[2]) * 3)
	EndIf
	DbSkip()
EndDo

Aadd(aHeadS,"VS7->(RecNo())")
nUsadoS:=nUsadoS+1
nPosRecS := Len(aHeadS) // para ser utilizado na função RetbLine (posicionando na tabela VS7)

aColsS:={}
DbSelectArea("VS7")
DbSetOrder(1)
DbSeek(xFilial()+M->VS6_NUMIDE)
While !eof() .and. M->VS6_NUMIDE == VS7_NUMIDE .and. xFilial("VS7") == VS7_FILIAL
	If VS7_TIPAUT == "2"
			aTemp := {.t.}
		for nCntFor = 2 to Len(aHeadS)
			aAdd(aTemp,&(aHeadS[nCntFor]))
		next
		aAdd(aColsS,aTemp)
		If nOpc == 2
			aColsS[Len(aColsS),1] := if(VS7_ITELIB=="S",.t.,.f.)
		Endif
	Endif
	DbSkip()
EndDo

If Len(aColsS) == 0
	aColsS:={Array(nUsadoS+1)}
	aColsS[1,1]:=.F.
	aColsS[1,nUsadoS+1]:=.F.
	For _ni:=2 to nUsadoS
		aColsS[1,_ni] := IIf(_ni<>nPosRecS,CriaVar(aHeadS[_ni]),0)
	Next
	lTemPedSrv := .f.
Endif

//####################################################
//# Montagem da tela da liberacao                    #
//####################################################
oDlg := MSDIALOG() :New(aSizeAut[7],0,aSizeAut[6],aSizeAut[5],cCadastro,,,,,,,,,.t.)
//#####################################################
//# Monta a enchoice do VS1 com os campos necessarios #
//#####################################################
aPosEnchoice := aClone(aPosObj[1])
oEnch := MSMGet():New( cAlias ,nReg,nOpc ,,,,aCpoEncS, aPosEnchoice,aCpos,nModelo,,,cTudoOk,oDlg,lF3,lMemoria,lColumn,caTela,lNoFolder, lProperty)
//#############################################################################
//# ListBox  de Pecas                                                         #
//#############################################################################
sl1 := aPosObj[2,4] - aPosObj[2,2]
@ aPosObj[2,1],aPosObj[2,2] LISTBOX oLbItens FIELDS HEADER "" ;
SIZE aPosObj[2,4] - aPosObj[2,2], aPosObj[2,3] - aPosObj[2,1] OF oDlg ;
ON DBLCLICK((If(nOpc # 2,If(aColsP[oLbItens:nAt,1],aColsP[oLbItens:nAt,1]:=.F.,aColsP[oLbItens:nAt,1]:=.T.),IIF(aColsP[oLbItens:nAt,1],oOk,oNo)),.f.)) PIXEL
oLbItens:aHeaders := aTitulo
oLbItens:aColSizes := aSizes
oLbItens:SetArray(aColsP)

oLbItens:bLine := { || RetbLine("P") }

//#############################################################################
//# ListBox  de servicos                                                      #
//#############################################################################
sl1 := aPosObj[3,4] - aPosObj[3,2]
@ aPosObj[3,1],aPosObj[3,2] LISTBOX oLbItensS FIELDS HEADER "" ;
SIZE aPosObj[3,4] - aPosObj[3,2], aPosObj[3,3] - aPosObj[3,1] OF oDlg ;
ON DBLCLICK((If(nOpc # 2,If(aColsS[oLbItensS:nAt,1],aColsS[oLbItensS:nAt,1]:=.F.,aColsS[oLbItensS:nAt,1]:=.T.),IIF(aColsS[oLbItensS:nAt,1],oOk,oNo)),.f.)) PIXEL
oLbItensS:aHeaders := aTituloS
oLbItensS:aColSizes := aSizesS
oLbItensS:SetArray(aColsS)

oLbItensS:bLine := { || RetbLine("S") }

//

oDlg:bInit := {|| EnchoiceBar(oDlg, { || If(OX003TUDOK(nOpc),OX003LIB(nOpc),.t.) } , { || nOpca := 0,lRet:=OX003SAIR(nOpc) },,aNewBot )}
oDlg:Activate()
//
Return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    | OFIXX003   | Autor |  Luis Delorme         | Data | 20/05/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Liberacao de Venda                                           |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Oficina / AutoPecas                                          |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OX003TUDOK(nOpc)

Local nCntFor
Local lParcial := .f.

Private lTodos := .t.
Private lNenhum := .t.
//
lProcessa := .t.
//
DBSelectArea("VAI")
DBSetOrder(4)
DBSeek(xFilial("VAI")+__cUserId)
//
If	lTemPedPec

	// Ponto de entrada para tratamento da Alçada de Liberação de Margem de Peças
	if ExistBlock("OX003TO1")

	   lRetorn := ExecBlock("OX003TO1",.f.,.f.)
	   if !lRetorn 
			return .f.
	   Endif

	Else

		For nCntFor:=1 to Len(aColsP)
			If aColsP[nCntFor,1] == .t.
				if VAI->(FieldPos("VAI_ADEPEC")) > 0
		  			if aColsP[nCntFor,5] > VAI->VAI_ADEPEC .or. aColsP[nCntFor,9] < VAI->VAI_AMLPEC
						MsgInfo(STR0036,STR0033)
						return .f.
					endif
				endif
				lNenhum := .f.
			else
				lTodos := .f.
			endif
		Next
	
	Endif

Endif

If	lTemPedSrv
	For nCntFor:=1 to Len(aColsS)
		If aColsS[nCntFor,1] == .t.
			lNenhum := .f.
		else
			lTodos := .f.
		endif
	Next
Endif
if !lNenhum .and. !lTodos
	lParcial := .t.
endif
// Liberacao Parcial
if lParcial
	MsgInfo(STR0032,STR0033)
	return .f.
endif
// Liberacao Total
if lTodos
	if !MsgYesNo(STR0034,STR0033)
		return .f.
	endif
endif
// Sem Liberacao 
if lNenhum
	if !Empty(VS6->VS6_NUMORC)
		if MsgYesNo(STR0035,STR0033)
			OXI001REVF(VS6->VS6_NUMORC, "0") 
		endif
	endif
	lProcessa := .f.
endif
//
return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    | OX003LIB   | Autor |  Luis Delorme         | Data | 20/05/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Liberacao de Venda                                           |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Oficina / AutoPecas                                          |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OX003LIB(nOpc)
Local nCntFor
if nOpc == 2 .or. !lProcessa
	oDlg:end()
	return .t.
endif

// Ponto de entrada chamado apos clicar em Reabrir Orçamento
if ExistBlock("OX003ALB")
   lRetorn := ExecBlock("OX003ALB",.f.,.f.)
   if !lRetorn 
		return .f.
   Endif
Endif

BEGIN TRANSACTION

dbSelectArea("VS6")
RecLock("VS6",.f.)
VS6->VS6_LIBPRO := substr(cUsuario,7,15)
VS6->VS6_DATAUT := dDataBase
VS6->VS6_HORAUT := val(substr(time(),1,2)+substr(time(),4,2))
cVar := aMemos[1][2]
MSMM(VS6->VS6_OBSMEM,TamSx3("VS6_OBSERV")[1],,&cVar,1,,,"VS6","VS6_OBSMEM")
VS6->(MsUnlock())
VS6->(dbGoTo(VS6->(Recno()))) // Desposiciona para atualizar tabela para SELECT retornar corretamente
// Pecas
DbSelectArea("VS7")
For nCntFor:=1 to Len(aColsP)
	If DbSeek(xFilial("VS7")+VS6->VS6_NUMIDE+aColsP[nCntFor,2])
		RecLock("VS7",.f.)
		If aColsP[nCntFor,1] == .t.
			VS7->VS7_ITELIB := "S"
		Else
			VS7->VS7_ITELIB := "N"
		Endif
		MsUnlock()
	Endif
Next
// Servicos
DbSelectArea("VS7")
For nCntFor:=1 to Len(aColsS)
	If DbSeek(xFilial("VS7")+VS6->VS6_NUMIDE+aColsS[nCntFor,2])
		RecLock("VS7",.f.)
		If aColsS[nCntFor,1] == .t.
			VS7->VS7_ITELIB := "S"
		Else
			VS7->VS7_ITELIB := "N"
		Endif
		MsUnlock()
	Endif
Next
//
If !Empty(VS6->VS6_NUMORC)
	VS1->(DBSetOrder(1))
	VS1->(DBSeek(xFilial("VS1")+VS6->VS6_NUMORC))
	If VS1->VS1_TIPORC == "2"
		// Se for orcamento de oficina verifica se a liberacao de peca E servico 
		// foi aprovada para atualizar status da OS
		If !Empty(VS1->VS1_NUMLIB) .and. (VS1->(FieldPos("VS1_NUMLIS")) > 0 .and. !Empty(VS1->VS1_NUMLIS))
			cSQL := "SELECT COUNT(*) NCONT"
			cSQL +=  " FROM " + RetSQLName("VS6") + " VS6"
			cSQL += " WHERE VS6.VS6_FILIAL = '" + xFilial("VS6") + "'"
			cSQL +=   " AND VS6.VS6_NUMIDE IN ('" + VS1->VS1_NUMLIB + "','" + VS1->VS1_NUMLIS + "')"
			cSQL +=   " AND VS6.VS6_DATAUT = '        '"
			cSQL +=   " AND VS6.D_E_L_E_T_ = ' '"
			If FM_SQL( cSQL ) == 0
				OFIXI001(VS6->VS6_NUMORC)
			EndIf
		Else
			OFIXI001(VS6->VS6_NUMORC)
		EndIf
	Else
		OFIXI001(VS6->VS6_NUMORC)
	EndIf
EndIf
END TRANSACTION
//
oDlg:end()
//
return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    | OX003SAIR  | Autor |  Luis Delorme         | Data | 20/05/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Liberacao de Venda                                           |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Oficina / AutoPecas                                          |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OX003SAIR(nOpc)
oDlg:end()
return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    | OX003SAIR  | Autor |  Luis Delorme         | Data | 20/05/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Liberacao de Venda                                           |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Oficina / AutoPecas                                          |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function RetbLine(cPar)

Local aRet := {}
Local nCntFor
If cPar == "P" // Pecas
	If nPosRecP > 0 .and. aColsP[oLbItens:nAt,nPosRecP] > 0
		VS7->(DbGoTo(aColsP[oLbItens:nAt,nPosRecP]))
	Endif
	for nCntFor := 1 to len(aLines)
		aAdd(aRet, &(aLines[nCntFor]) )
	next
Else //cPar == "S" // Servicos
	If nPosRecS > 0 .and. aColsS[oLbItensS:nAt,nPosRecS] > 0
		VS7->(DbGoTo(aColsS[oLbItensS:nAt,nPosRecS]))
	Endif
	for nCntFor := 1 to len(aLinesS)
		aAdd(aRet, &(aLinesS[nCntFor]) )
	next
Endif
return aRet


///////////////////////////////////////////////////////////////////////////////
// Funcao   : FS_OX03RGER                                                    //
// Descricao: para mostrar botão para visualização da avaliacao de resultado //
//            na liveração do desconto.                                      //
// Tirada do OFIOM170 - BOBY FNC-17983 - 17/08/10                            //
///////////////////////////////////////////////////////////////////////////////
Function FS_OX03RGER()

Local nCont     := 0
Local bCampo    := { |nCPO| Field(nCPO) }
Local aVetVal   := {}
Local aSomaStru := {}
Local x			:= 0
Local _ni		:= 0
Local n_		:= 0
Local nCnt		:= 0
Private cSimVda := " "

cTipLib := VS6->VS6_TIPAUT

If cTipLib == "1"  //Pecas 

   Private aColsP
   Private aHeaderP
   Private nUsadoP
   Private cCodVen
   Private nTotNot,nTotDes, nTotOrc
   Private aColsc,aIteParc
	cSimVda := "P" // Pecas

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Posiciona no VS1 p/ pegar o Vendedor                         ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   DbSelectArea("VS1")
   DbSeek(xFilial("VS1")+VS6->VS6_NUMORC)
   For x:=1 to FCount()
       &("M->"+FieldName(x)) := &(FieldName(x))
   Next

   DbSelectArea("SA3")
   DbSetOrder(1)
   DbSeek(xFilial("SA3")+VS1->VS1_CODVEN)
   cCodVen := SA3->A3_COD
   nTotDes := VS1->VS1_VALDES
   nTotNot := VS1->VS1_VTOTNF
   nTotOrc := VS1->VS1_VTOTNF
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Cria o aCols Pecas                                           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   nUsadoP:=0
   DbSelectArea("SX3")
   DbSeek("VS3")
   aHeaderP:={}
   While !Eof().And.(x3_arquivo=="VS3")
      If X3USO(x3_usado) .AND. cNivel >= x3_nivel .And. ( ! Trim(SX3->X3_CAMPO) $ "VS3_NUMORC" )
         nUsadoP++
         Aadd(aHeaderP,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
         x3_tamanho, x3_decimal,x3_valid,;
         x3_usado, x3_tipo, x3_arquivo, x3_context, x3_relacao, x3_reserv } )
         wVar := "M->"+x3_campo
         &wVar := CriaVar(x3_campo)
      Endif
      DbSkip()
   EndDo

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Monta o aCols Pecas                                          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   aColsP := {}
   DbSelectArea("VS3")
   DbSetOrder(1)
   DbGotop()
   Fg_Seek("VS3","VS1->VS1_NUMORC",1,.F.)
   While VS3->VS3_FILIAL == xFilial("VS3") .and. VS3->VS3_NUMORC == VS1->VS1_NUMORC .and. !eof()
      aAdd(aColsP,Array(nUsadoP+1))
      For _ni:=1 to nUsadoP
          aColsP[Len(aColsP),_ni]:=If(aHeaderP[_ni,10] # "V",FieldGet(FieldPos(aHeaderP[_ni,2])),CriaVar(aHeaderP[_ni,2]))
      Next
      DbSkip()
   Enddo   

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Monta o aCols da Entrada                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   nUsadoC:=0
   DbSelectArea("SX3")
   DbSeek("VS9")
   aHeaderC:={}
   While !Eof().And.(x3_arquivo=="VS9")
      If X3USO(x3_usado) .AND. cNivel >= x3_nivel .And. ( Trim(SX3->X3_CAMPO) $ "VS9_TIPPAG#VS9_DESPAG#VS9_DATPAG#VS9_VALPAG#VS9_REFPAG")
         nUsadoC++
         Aadd(aHeaderC,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
         x3_tamanho, x3_decimal,x3_valid,;
         x3_usado, x3_tipo, x3_arquivo, x3_context, x3_relacao, x3_reserv } )
         wVar := "M->"+x3_campo
         &wVar := CriaVar(x3_campo)
      Endif
      DbSkip()
   EndDo
 	
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Monta o aCols da Entrada                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aColsC:={Array(nUsadoC+1)}
   aColsC[1,nUsadoC+1]:=.F.
   For _ni:=1 to nUsadoC
        aColsC[1,_ni]:=CriaVar(aHeaderC[_ni,2])
   Next


   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Itens do Parcelamento                                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 
   aIteParc := {{cTod(""),0}}

   cTipAva  := "2"
   cOpeMov2 := if(VS1->VS1_NOROUT=="0","1","2")

   FS_AVALIARES()
	 
Elseif cTipLib == "2"

   Private aStruP  := {}
   Private aStruS  := {}
   Private aStruO  := {}
   Private cCodMap
   Private cOutMoed
   Private cSimOMoe
   Private lCalcTot:= .f.
   Private cCpoDiv := "    1"
   Private cNumIde
   cSimVda := "S"
   cTipAva := "4"

   If !PERGUNTE("ATDOFI")
       return .t.
   EndIf

   cMapPecas := Mv_Par01
   cMapSrvcs := Mv_Par02
   cMapOdSrv := Mv_Par03

   cOutMoed := GetMv("MV_SIMB"+Alltrim(GetMv("MV_INDMFT")))
   cSimOMoe := Val(Alltrim(GetMv("MV_INDMFT")))
   cNumLib := VS6->VS6_NUMIDE
*******************************************************************************
   nNumero := VS6->VS6_NUMIDE
   cParPro := "1"
   cContChv:= "VEC_NUMORC"
   cParTem := ""
   &&cArqPes := ""

*** Avaliacao de Pecas ********************************************************

   aSomaStru := {}
   cCpoDiv := "    1"
   lCalcTot := .f.

   If FG_SEEK("VSY","VS6->VS6_NUMIDE",1,.f.)

      DbSelectArea("VSY")

      While VS6->VS6_NUMIDE == VSY_NUMIDE .and. VSY->VSY_FILIAL == xFilial("VSY") .and. !eof()

         DbSelectArea("VOQ")
         FG_Seek("VOQ","cMapPecas",1,.f.)
         FG_SEEK("SB1","VSY->VSY_GRUITE+VSY->VSY_CODITE",7,.f.)
         nPosVet := aScan(aStruP,{|x| x[3]+x[7] == SB1->B1_COD+VOQ_CODIGO})
         ncont := nPosVet
         while cMapPecas == VOQ->VOQ_CODMAP .and. VOQ->VOQ_FILIAL == xFilial("VOQ") .and. !eof()

            If VOQ_INDATI != "1" && Sim
               DbSkip()
               Loop
            Endif

            cDescVOQ :=if(VOQ->VOQ_ANASIN#"0",Space(7)+VOQ_DESAVA,VOQ_DESAVA)

            If nPosVet == 0
               aadd(aStruP,{ VSY->VSY_NUMOSV,,SB1->B1_COD,;
                              VOQ_CLAAVA,cDescVOQ,VOQ_ANASIN,VOQ_CODIGO,VOQ_SINFOR,0,0,SB1->B1_GRUPO+" "+SB1->B1_CODITE,0,0,.f.,VOQ->VOQ_PRIFAI,VOQ->VOQ_SEGFAI,VOQ_FUNADI,VOQ_CODIMF,dDataBase,0,0,VOQ_CTATOT})
               aadd(aSomaStru,{0,0,0,0,0,0})
            Else

               aStruP[nCont,1]  := VSY->VSY_NUMOSV
               aStruP[nCont,2]  := Nil
               aStruP[nCont,3]  := SB1->B1_COD
               aStruP[nCont,4]  := VOQ_CLAAVA
               aStruP[nCont,5]  := cDescVOQ
               aStruP[nCont,6]  := VOQ_ANASIN
               aStruP[nCont,7]  := VOQ_CODIGO
               aStruP[nCont,8]  := VOQ_SINFOR
               aStruP[nCont,9]  := 0
               aStruP[nCont,10] := 0
               aStruP[nCont,11] := SB1->B1_GRUPO+" "+SB1->B1_CODITE
               aStruP[nCont,12] := 0
               aStruP[nCont,13] := 0
               aStruP[nCont,14] := .f.
               aStruP[nCont,15] := VOQ->VOQ_PRIFAI
               aStruP[nCont,16] := VOQ->VOQ_SEGFAI
               aStruP[nCont,17] := VOQ_FUNADI
               aStruP[nCont,18] := VOQ_CODIMF
               aStruP[nCont,19] := dDataBase
               aStruP[nCont,20] := 0
               aStruP[nCont,21] := 0

            Endif

            nCont++

            DbSkip()

         Enddo

         DbSelectArea("VSY")

         cNumero := VS6->VS6_NUMIDE
         aStruP := FG_CalcVlrs(aStruP,SB1->B1_COD,cCpoDiv)

         If nPosVet == 0
            cCpoDiv := cCpoDiv + "#" + str(len(aStruP)+1,5)
         Endif

         FG_Seek("VOQ","cMapPecas",1,.f.)
         FG_SEEK("SB1","VSY->VSY_GRUITE+VSY->VSY_CODITE",7,.f.)
         nPosVet := aScan(aStruP,{|x| x[3]+x[7] == SB1->B1_COD+VOQ->VOQ_CODIGO})
         If nPosVet == 0
            nPosVet := 1
         Endif

         For n_:=nPosVet to Len(aSomaStru)
             aSomaStru[n_,1] += aStruP[n_,9]
                     aSomaStru[n_,3] += aStruP[n_,12]
             aSomaStru[n_,5] += aStruP[n_,20]
         Next

         For n_:=1 to Len(aSomaStru)
             aStruP[n_,9]  := aSomaStru[n_,1]
                 aStruP[n_,12] := aSomaStru[n_,3]
             aStruP[n_,20] := aSomaStru[n_,5]
         Next

         dbSkip()

      EndDo

      lCalcTot:= .t.

      DbSelectArea("VOQ")
      FG_Seek("VOQ","cMapPecas",1,.f.)

      While cMapPecas == VOQ->VOQ_CODMAP .and. VOQ->VOQ_FILIAL == xFilial("VOQ") .and. !eof()

         If VOQ_INDATI != "1" && Sim
            DbSkip()
            Loop
         Endif

         cDescVOQ :=if(VOQ->VOQ_ANASIN#"0",Space(7)+VOQ_DESAVA,VOQ_DESAVA)
         aadd(aStruP,{ VSY->VSY_NUMOSV,,STR0031,; //"Total da Venda"
         VOQ_CLAAVA,cDescVOQ,VOQ_ANASIN,VOQ_CODIGO,VOQ_SINFOR,0,0,SB1->B1_GRUPO+" "+SB1->B1_CODITE,0,0,.f.,VOQ->VOQ_PRIFAI,VOQ->VOQ_SEGFAI,VOQ_FUNADI,VOQ_CODIMF,dDataBase,0,0,VOQ_CTATOT})

         DbSkip()

      EndDo

   
   
      cNumero := VS6->VS6_NUMIDE
      aStruP := FG_CalcVlrs(aStruP,STR0031,cCpoDiv) //"Total da Venda"

   EndIf

   *** Avaliacao de Servicos ********************************************

   aSomaStru := {}
   cCpoDiv := "    1"
   lCalcTot := .f.

   If FG_SEEK("VSZ","VS6->VS6_NUMIDE",1,.f.)

      DbSelectArea("VSZ")
      While  VS6->VS6_NUMIDE == VSZ_NUMIDE .and. VSZ->VSZ_FILIAL == xFilial("VSZ") .and. !eof()

         DbSelectArea("VOQ")
         FG_Seek("VOQ","cMapSrvcs",1,.f.)
         nPosVet := aScan(aStruS,{|x| x[3]+x[7] == VSZ->VSZ_CODSER+VOQ_CODIGO})
         nCont := nPosVet

         While cMapSrvcs == VOQ->VOQ_CODMAP .and. VOQ->VOQ_FILIAL == xFilial("VOQ") .and. !eof()

            If VOQ_INDATI != "1" && Sim
               DbSkip()
               Loop
            Endif

            cDescVOQ :=if(VOQ->VOQ_ANASIN#"0",Space(7)+VOQ_DESAVA,VOQ_DESAVA)

            If nPosVet == 0
               aAdd(aStruS,{ VSZ->VSZ_NUMOSV,,VSZ->VSZ_CODSER,;
                    VOQ_CLAAVA,cDescVOQ,VOQ_ANASIN,VOQ_CODIGO,VOQ_SINFOR,0,0,VSZ->VSZ_CODSER,0,0,.f.,VOQ->VOQ_PRIFAI,VOQ->VOQ_SEGFAI,VOQ_FUNADI,VOQ_CODIMF,dDataBase,0,0,VOQ_CTATOT})
               aAdd(aSomaStru,{0,0,0,0,0,0})
            Else
               aStruS[nCont,1]  := VSZ->VSZ_NUMOSV
               aStruS[nCont,2]  := Nil
               aStruS[nCont,3]  := VSZ->VSZ_CODSER
               aStruS[nCont,4]  := VOQ_CLAAVA
               aStruS[nCont,5]  := cDescVOQ
               aStruS[nCont,6]  := VOQ_ANASIN
               aStruS[nCont,7]  := VOQ_CODIGO
               aStruS[nCont,8]  := VOQ_SINFOR
               aStruS[nCont,9]  := 0
               aStruS[nCont,10] := 0
               aStruS[nCont,11] := VSZ->VSZ_CODSER
               aStruS[nCont,12] := 0
               aStruS[nCont,13] := 0
               aStruS[nCont,14] := .f.
               aStruS[nCont,15] := VOQ->VOQ_PRIFAI
               aStruS[nCont,16] := VOQ->VOQ_SEGFAI
               aStruS[nCont,17] := VOQ_FUNADI
               aStruS[nCont,18] := VOQ_CODIMF
               aStruS[nCont,19] := dDataBase
               aStruS[nCont,20] := 0
               aStruS[nCont,21] := 0
            Endif

            nCont ++

            DbSkip()

         EndDo

         DbSelectArea("VSZ")
         nArea := GetArea()

         cNumero := VS6->VS6_NUMIDE + VSZ->VSZ_CODSER + VSZ->VSZ_NUMOSV
         aStruS := FG_CalcVlrs(aStruS,VSZ->VSZ_CODSER,cCpoDiv)

         If nPosVet == 0
            cCpoDiv := cCpoDiv + "#" + str(len(aStruS)+1,5)
         Endif

         FG_Seek("VOQ","cMapSrvcs",1,.f.)
         nPosVet := aScan(aStruS,{|x| x[3]+x[7] == VSZ->VSZ_CODSER+VOQ->VOQ_CODIGO})
         If nPosVet == 0
            nPosVet := 1
         Endif

         For n_:=nPosVet to Len(aSomaStru)
             aSomaStru[n_,1] += aStruS[n_,9]
                     aSomaStru[n_,3] += aStruS[n_,12]
             aSomaStru[n_,5] += aStruS[n_,20]
         Next

         For n_:=1 to Len(aSomaStru)
             aStruS[n_,9]  := aSomaStru[n_,1]
                 aStruS[n_,12] := aSomaStru[n_,3]
             aStruS[n_,20] := aSomaStru[n_,5]
         Next

         DbSelectArea("VSZ")
         RestArea(nArea)
         dbSkip()

      EndDo

      lCalcTot:= .t.

      DbSelectArea("VOQ")
      FG_SEEK("VOQ","cMapSrvcs",1,.f.)

      while cMapSrvcs == VOQ->VOQ_CODMAP .and. VOQ->VOQ_FILIAL == xFilial("VOQ") .and. !eof()

         If VOQ_INDATI != "1" && Sim
            DbSkip()
            Loop
         Endif

         cDescVOQ :=if(VOQ->VOQ_ANASIN#"0",Space(7)+VOQ_DESAVA,VOQ_DESAVA)
         aadd(aStruS,{ VSZ->VSZ_NUMOSV,,STR0031,; //"Total da Venda"
         VOQ_CLAAVA,cDescVOQ,VOQ_ANASIN,VOQ_CODIGO,VOQ_SINFOR,0,0,VSZ->VSZ_CODSER,0,0,.f.,VOQ->VOQ_PRIFAI,VOQ->VOQ_SEGFAI,VOQ_FUNADI,VOQ_CODIMF,dDataBase,0,0,VOQ_CTATOT})
         DbSkip()

      EndDo

      cNumero := VS6->VS6_NUMIDE
      aStruS := FG_CalcVlrs(aStruS,STR0031,cCpoDiv) //"Total da Venda"

   EndIf

   *** Avaliacao da Ordem de Servico *********************************************

   aSomaStru := {}
   cCpoDiv := "    1"

   If FG_SEEK("VSY","VS6->VS6_NUMIDE",1,.f.)

      DbSelectArea("VSY")

      While VS6->VS6_NUMIDE == VSY_NUMIDE .and. VSY->VSY_FILIAL == xFilial("VSY") .and. !eof()

         DbSelectArea("VOQ")
         FG_Seek("VOQ","cMapOdSrv",1,.f.)

         while cMapPecas == VOQ->VOQ_CODMAP .and. VOQ->VOQ_FILIAL == xFilial("VOQ") .and. !eof()

            If VOQ_INDATI != "1" && Sim
               DbSkip()
               Loop
            Endif

            FG_SEEK("SB1","VO3->VO3_GRUITE+VO3->VO3_CODITE",7,.f.)

            cDescVOQ :=if(VOQ->VOQ_ANASIN#"0",Space(7)+VOQ_DESAVA,VOQ_DESAVA)
            aadd(aStruO,{ VSY->VSY_NUMOSV,,SB1->B1_COD,;
            VOQ_CLAAVA,cDescVOQ,VOQ_ANASIN,VOQ_CODIGO,VOQ_SINFOR,0,0,SB1->B1_GRUPO+" "+SB1->B1_CODITE,0,0,.f.,VOQ->VOQ_PRIFAI,VOQ->VOQ_SEGFAI,VOQ_FUNADI,VOQ_CODIMF,dDataBase,0,0,VOQ_CTATOT})

            DbSkip()

         Enddo

         DbSelectArea("VSY")

         cNumero := VS6->VS6_NUMIDE
         aStruO := FG_CalcVlrs(aStruO,SB1->B1_GRUPO+" "+SB1->B1_CODITE,cCpoDiv)
         cCpoDiv := cCpoDiv + "#" + str(len(aStruO)+1,5)
         DbSkip()

      EndDo

   EndIf

   If FG_SEEK("VSZ","VS6->VS6_NUMIDE",1,.f.)

      DbSelectArea("VSZ")

      While VS6->VS6_NUMIDE == VSZ_NUMIDE .and. VSZ->VSZ_FILIAL == xFilial("VSZ") .and. !eof()

         DbSelectArea("VOQ")
         FG_Seek("VOQ","cMapOdSrv",1,.f.)

         While cMapOdSrv == VOQ->VOQ_CODMAP .and. VOQ->VOQ_FILIAL == xFilial("VOQ") .and. !eof()

            If VOQ_INDATI != "1" && Sim
               DbSkip()
               Loop
            Endif

            cDescVOQ :=if(VOQ->VOQ_ANASIN#"0",Space(7)+VOQ_DESAVA,VOQ_DESAVA)
            aadd(aStruO,{ VSZ->VSZ_NUMOSV,,VSZ->VSZ_CODSER,;
            VOQ_CLAAVA,cDescVOQ,VOQ_ANASIN,VOQ_CODIGO,VOQ_SINFOR,0,0,VSZ->VSZ_CODSER,0,0,.f.,VOQ->VOQ_PRIFAI,VOQ->VOQ_SEGFAI,VOQ_FUNADI,VOQ_CODIMF,dDataBase,0,0,VOQ_CTATOT})

            DbSkip()

         Enddo

         DbSelectArea("VSZ")

         cNumero := VS6->VS6_NUMIDE
         aStruO := FG_CalcVlrs(aStruO,VSZ->VSZ_CODSER,cCpoDiv)
         cCpoDiv := cCpoDiv + "#" + str(len(aStruO)+1,5)
         DbSkip()

      EndDo                                                                       

   EndIf

   lCalcTot:= .t.

   DbSelectArea("VOQ")
   FG_SEEK("VOQ","cMapOdSrv",1,.f.)

   While cMapOdSrv == VOQ->VOQ_CODMAP .and. VOQ->VOQ_FILIAL == xFilial("VOQ") .and. !eof()

      If VOQ_INDATI != "1" && Sim
         DbSkip()
         Loop
      Endif

      cDescVOQ :=if(VOQ->VOQ_ANASIN#"0",Space(7)+VOQ_DESAVA,VOQ_DESAVA)
      aadd(aStruO,{ VSZ->VSZ_NUMOSV,,STR0031,; //"Total da Venda"
      VOQ_CLAAVA,cDescVOQ,VOQ_ANASIN,VOQ_CODIGO,VOQ_SINFOR,0,0,VSZ->VSZ_CODSER,0,0,.f.,VOQ->VOQ_PRIFAI,VOQ->VOQ_SEGFAI,VOQ_FUNADI,VOQ_CODIMF,dDataBase,0,0,VOQ_CTATOT})

      DbSkip()

   EndDo

   cNumero := VS6->VS6_NUMIDE
   aStruO := FG_CalcVlrs(aStruO,STR0031,cCpoDiv) //"Total da Venda"

   FG_ResAva(cOutMoed,3,"S","","OFIOM160",{aStruP,aStruS,aStruO})

Else

   // Veiculos
   cTipAva := "2" 

   PERGUNTE("LIBVEI")

   cCodMap  := Mv_Par01
   cOutMoed := GetMv("MV_SIMB"+Alltrim(GetMv("MV_INDMFT")))
   cSimOMoe := Val(Alltrim(GetMv("MV_INDMFT")))

   DbSelectArea("VV0")
   DbSetOrder(1)
   DbGotop()
   DbSeek(xFilial("VV0")+"00"+VS6->VS6_NUMORC)

   DbSelectArea("VVA")
   DbSetOrder(1)
   DbGotop()
   DbSeek(xFilial("VVA")+"00"+VS6->VS6_NUMORC)

   DbSelectArea("VV1")
   DbSetOrder(2)
   DbGotop()
   DbSeek(xFilial("VV1")+VVA->VVA_CHASSI)

	FG_DesVei(VV1->VV1_TRACPA,VV1->VV1_CHAINT,"D")
	FG_DesVei(VV1->VV1_TRACPA,VV1->VV1_CHAINT,"R")

   aStru   := {}
   cTipAva := "1" 
   cCpoDiv := "    1"
   cTipFat := VV0->VV0_TIPFAT
   lCarBott:= .t.
   cSimVda := "V"

   DbSelectArea("VS5")
   FG_Seek("VS5","cCodMap",1,.f.)

   DbSelectArea("VOQ")
   FG_Seek("VOQ","cCodMap",1,.f.)

   while !eof() .and. VOQ->VOQ_FILIAL == xFilial("VOQ")

      If !(cTipFat $ VOQ_TIPFAT)
         DbSkip()
         Loop
      Endif

      If VOQ_INDATI # "1" && Sim
         DbSkip()
         Loop
      Endif

      If VOQ_CODMAP # cCodMap
         Exit
      Endif

      cDescVOQ :=if(VOQ->VOQ_ANASIN#"0",Space(7)+VOQ_DESAVA,VOQ_DESAVA)
      aadd(aStru,{ VV0->VV0_NUMTRA,VV1->VV1_TRACPA,VV1->VV1_CHAINT,;
      VOQ_CLAAVA,cDescVOQ,VOQ_ANASIN,VOQ_CODIGO,VOQ_SINFOR,0,0,VV1->VV1_CHASSI,0,0,.f.,VOQ->VOQ_PRIFAI,VOQ->VOQ_SEGFAI,VOQ_FUNADI,VOQ_CODIMF,VV0->VV0_DATMOV,0,0,VOQ_CTATOT})

      DbSkip()

   Enddo

   DbSelectArea("VV0")
   For nCnt := 1 TO FCount()
       cNome := Substr(FieldName(nCnt),5)
       M->&(EVAL(bCampo,nCnt)) := &("VV0->VV0_"+cNome)
   Next

   DbSelectArea("VVA")
   For nCnt := 1 TO FCount()
       cNome := Substr(FieldName(nCnt),5)
       M->&(EVAL(bCampo,nCnt)) := &("VVA->VVA_"+cNome)
   Next

   FG_CalcVlrs(aStru,VV1->VV1_CHAINT)
   FG_RESAVA(cOutMoed,3,"V","","OFIOM170")

Endif

Return
