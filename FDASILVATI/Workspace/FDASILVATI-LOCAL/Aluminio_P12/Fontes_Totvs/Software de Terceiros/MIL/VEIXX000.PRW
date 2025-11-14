// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 134    º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#include "Protheus.ch"
#include "VEIXX000.CH"

/////// Operacoes (VVF_OPEMOV)////////

  // 0=Normal
  // 1=Ped.Fabrica
  // 2=Remessa
  // 3=Transferencia
  // 4=Consignacao
  // 5=Devolucao
  // 6=Frete
  // 7=Retorno de Remessa
  // 8=Retorno de Consignacao

//////////////////////////////////////

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    | VEIXX000   | Autor |  Luis Delorme         | Data | 27/01/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Entrada de Veiculos                                          |##
##|          | Executa a entrada de veiculos por todas as modalidades.      |##
##|          | Possui interface de integracao.                              |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VEIXX000(xAutoCab,xAutoItens,xAutoCP,nOpc,xOpeMov,xAutoAux,xMostraMsg,xSX5NumNota)
Local aBotAux := {}
//
Local nCntFor							// Variavel de loop dos FOR
Local nTamGru := TamSx3("B1_GRUPO")[1]	// Tamanho da variavel de grupo
//
Private bRefresh := { || .t. }				// Variavel necessaria ao MAFISREF
Private aCampos  := {}							// Variavel de integracao com o VEIVA010
Private cChassi  := {}							// Variavel de integracao com o VEIVA010
Private aIteParc := { { ctod(""),0 } }	// Vetor contendo os titulos a pagar
//
Private cGruVei  := Left(GetMv("MV_GRUVEI")+space(nTamGru),nTamGru)
Private cUsaGrVA := GetNewPar("MV_MIL0010","0") // O Módulo de Veículos trabalhará com Veículos Agrupados por Modelo no SB1 ? (0=Nao / 1=Sim)
//
Private aMemos   := {{"VVF_OBSMEM","VVF_OBSERV"}}
Private aMemos2  := {{"VVF_OBSMNF","VVF_OBSENF"}}
//
Private lAbortPrint	:= .f.	// Variavel de Aborto de Operacao
Private cX0OpeMov := xOpeMov		// Tipo de Operacao de entrada
Private cSerie, cNumero					// Serie e numero da NF quando formulario proprio
Private lMudouNum := .f. 				// Indica se houve mudanca da sequencia de nota fiscal
Private lLivreDebito := .f.				// Indica se sera gerado titulo (avaliacao de veiculos)
// Variaveis de integracao
Private lMostraMsg := IIF(xMostraMsg==NIL,.t.,xMostraMsg)
Private aAutoCab := {} 					// Cabecalho da NF (VVF)
Private aAutoItens := {}				// Itens da NF (VVG)
Private aAutoIteParc := {}				// Como pagar (SE2)
Private aAutoAux := {}					// Auxiliar (para retornos de remessa/consignado)
// 'lVX000Auto' indica se todos os vetores de integracao foram preenchidos
Private lVX000Auto := ( xAutoCab<>NIL .and. xAutoItens<> NIL .and. ;
xAutoCP<>NIL .and. nOpc<>NIL .and. xOpeMov<>NIL )
// VARIAVEIS DE CONTROLE DA TELA (OBJETOS)
Private aTitulo := {STR0001,STR0002}	// Dados da Nota Fiscal","Como Pagar # Titulo dos folders
Private oFnt1 := TFont():New( "System", , 12 )
Private oSayE34
Private oSayE21
Private oGetE21
Private oFnt2 := TFont():New( "Courier New", , 16,.t. )
Private oFnt3 := TFont():New( "Arial", , 14,.t. )
// Variaveis do Folder 2 - Como Pagar
Private dDataIni := ctod(" ")
Private nDias1P
Private nParcel
Private nInterv
Private lImpXml := FM_PILHA("U_IMPXMLV")
Private n := 1
Private cCliForA := ""//GetNewPar("MV_CLFRRC","") 
//
Private aNewBot := {}
//
Default xSX5NumNota := {.t.,"",""}

//
if !(FindFunction("FMX_CNPJLB")) .or. !FMX_CNPJLB()
	If !AMIIn(11) .or. (!FMX_AMIIn({"VEIVC140", "VEIXA001", "VEIXA002", "VEIXA003", "VEIXA004", "VEIXA005", "VEIXA006", "VEIXA007", "VEIXA008", "VEIXA012", "VEIXA016", "VEIXA017" ,"VEIXA021", "VEIXA026", "VEIXA027","OFIIA340","VEIXA340","VEIXA018","VEIXA030","VEIXA040","VEIVC210","IMPXMLV","VEIVC260"}))
		Return()
	EndIf
endif
// O botão somente deve aparecer em casos de entradas por compra
If cX0OpeMov != nil
	If cX0OpeMov == "0"
		aNewBot := { 	{"PEDIDO",    {|| VX000CPCPR()  }, STR0090 } }
	EndIf
	If ( ExistBlock("VX000BOT") )
		aBotAux := ExecBlock("VX000BOT",.F.,.F.,{nOpc,cX0OpeMov,aNewBot})
		If ( ValType(aBotAux) == "A" )
			aNewBot := aClone(aBotAux)
		EndIf
	EndIf
EndIf
//
If cCadastro == NIL
	cCadastro := STR0003 //Entrada de Veiculos
EndIf
// Se for detectado que trata-se de integracao faz os vetores receberem os parametros
If lVX000Auto
	aAutoItens	:= xAutoItens
	aAutoCab		:= xAutoCab
	aIteParc		:= xAutoCP
	aAutoAux 	:= IIF(xAutoAux==NIL,{},xAutoAux)
EndIf
// Na integracao as variaveis abaixo nao existirao,
// por isso precisamos carrega-las manualmente
INCLUI 	:= nOpc==3
ALTERA 	:= nOpc==4
EXCLUI 	:= nOpc==5
//#############################################################################
//# Chama a tela contendo os dados do veiculo                                 #
//#############################################################################
DBSelectArea("VVF")
lRet := VX000EXEC(alias(),Recno(),nOpc,xSX5NumNota)
//
Return lRet
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Programa  | VX000EXEC  |Autor  | Luis Delorme          | Data | 11/12/08 |##
##+----------+------------+-------+-----------------------+------+----------´##
##|Descri‡„o | Entrada de Veiculos                                          |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000EXEC(cAlias,nReg,nOpc,xSX5NumNota)
Local lRet      := .f.
//
Local nCntFor
Local nCntFor2
Local aObjects 	:= {}
Local aObjects1	:= {}
Local aObjects2	:= {}
Local aSizeAut	:= MsAdvSize(.t.)
Private aCliFor  := X3CBOXAVET("VVF_CLIFOR","0")
//
Default xSX5NumNota := {.t.,"",""}
/*
1 -> Linha inicial area trabalho
2 -> Coluna inicial area trabalho
3 -> Linha final area trabalho
4 -> Coluna final area trabalho
5 -> Coluna final dialog
6 -> Linha final dialog
7 -> Linha inicial dialog
*/
// Local bCampo	  := { |nCPO| Field(nCPO) }
//
// MONTA ESPACAMENTO DAS TELAS
//
// TELA SUPERIOR (ENCHOICE) - TAMANHO VERTICAL VARIAVEL
AAdd( aObjects, { 0,	115, .T., .F. } )
// TELA CENTRAL (GETDADOS) - TAMANHO VERTICAL FIXO
AAdd( aObjects, { 0,	20, .T., .T. } )
// TELA INFERIOR (FOLDER) - TAMANHO VERTICAL FIXO
AAdd( aObjects, { 0,	70, .T., .F. } )
aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ],aSizeAut[ 3 ] ,aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )
// ESPACAMENTO DA TELA DE FOLDER - QUATRO LINHAS DE TAMANHO FIXO + FINAL VARIAVEL
AAdd( aObjects1, { 0, 10, .T., .f. } )
AAdd( aObjects1, { 0, 10, .T., .f. } )
AAdd( aObjects1, { 0, 10, .T., .f. } )
AAdd( aObjects1, { 0, 10, .T., .f. } )
AAdd( aObjects1, { 0, 0, .T., .T. } )
aAbaInt := {0, 0, aPosObj[3,4]-aPosObj[3,2], aPosObj[3,3]-aPosObj[3,1]-14, 3, 3}
aPosAba1 := MsObjSize( aAbaInt, aObjects1 )
// ESPACAMENTO DA TELA DE CABECALHO -  DOZE LINHAS DE TAMANHO FIXO + FINAL VARIAVEL
AAdd( aObjects2, { 0, 08, .T., .f. } )
AAdd( aObjects2, { 0, 08, .T., .f. } )
AAdd( aObjects2, { 0, 08, .T., .f. } )
AAdd( aObjects2, { 0, 08, .T., .f. } )
AAdd( aObjects2, { 0, 08, .T., .f. } )
AAdd( aObjects2, { 0, 08, .T., .f. } )
AAdd( aObjects2, { 0, 08, .T., .f. } )
AAdd( aObjects2, { 0, 08, .T., .f. } )
AAdd( aObjects2, { 0, 08, .T., .f. } )
AAdd( aObjects2, { 0, 08, .T., .f. } )
AAdd( aObjects2, { 0, 08, .T., .f. } )
AAdd( aObjects2, { 0, 08, .T., .f. } )
AAdd( aObjects2, { 0, 0, .T., .T. } )
aAbaCab := { aPosObj[1,2], aPosObj[1,1], aPosObj[1,4], aPosObj[1,3] , 3, 3 }
aPosAbaCab := MsObjSize( aAbaCab, aObjects2 )
//
// Zera variaveis de controle dos objetos
//
aIteParc := { { ctod(""),0 } }
dDataIni 	:= ctod(" ")
nDias1P 		:= 0
nParcel 		:= 0
nInterv 		:= 0
//##########################################
//# Cria variaveis M->????? da Enchoice    #
//##########################################
dbSelectArea("VVF")
dbSetOrder(1)
//
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("VVF")
//
// FILTRA OS CAMPOS DA ENCHOICE DEPENDENDO DO TIPO DE NOTA DE ENTRADA
//
If cX0OpeMov $ "01"
	cFiltrVVFS := "VVF_CONFRE#VVF_TESFRE#VVF_OPEMOV#VVF_NUMTRA#VVF_TRACPA#VVF_VALMOV#"
	cFiltrVVFS += "VVF_TOTSEG#VVF_TOTFRE#VVF_VBAIPI#VVF_ALIIPI#VVF_VALIPI#VVF_VBAICM#"
	cFiltrVVFS += "VVF_TOTICM#VVF_ICMRET#VVF_NUMPED#VVF_ALIICM#VVF_TIPMOV"
	cFiltrVVG := "VVG_PICOSB"
ElseIf cX0OpeMov $ "24"
	cFiltrVVFS := "VVF_CONFRE#VVF_TESFRE#VVF_OPEMOV#VVF_NUMTRA#VVF_DATSAI#VVF_CODBCO#"
	cFiltrVVFS += "VVF_CODAGE#VVF_CODCOM#VVF_TRACPA#VVF_VALMOV#VVF_TOTSEG#VVF_TOTFRE#"
	cFiltrVVFS += "VVF_DESACE#VVF_VBAIPI#VVF_ALIIPI#VVF_VBAICM#VVF_ALIICM#VVF_TOTICM#"
	cFiltrVVFS += "VVF_ICMRET#VVF_NUMPED#VVF_TIPMOV"
	cFiltrVVG  := "VVG_VCNVEI#VVG_CODIND#VVG_CONFRE#VVG_PICOSB"
ElseIf cX0OpeMov $ "378"
	cFiltrVVFS := "VVF_TESFRE#VVF_OPEMOV#VVF_NUMTRA#VVF_DATSAI#VVF_CODCOM#VVF_TRACPA#"
	cFiltrVVFS += "VVF_VALMOV#VVF_TOTSEG#VVF_TOTFRE#VVF_DESACE#VVF_VBAIPI#VVF_ALIIPI#"
	cFiltrVVFS += "VVF_VALIPI#VVF_VBAICM#VVF_ALIICM#VVF_TOTICM#VVF_ICMRET#VVF_CONFRE#"
	cFiltrVVFS += "VVF_NUMPED#VVF_TIPMOV"
	cFiltrVVG  := "VVG_VCNVEI#VVG_CODIND#VVG_CONFRE#VVG_PICOSB"
ElseIf cX0OpeMov == "5"
	cFiltrVVFS := "VVF_CONFRE#VVF_TESFRE#VVF_OPEMOV#VVF_NUMTRA#VVF_TRACPA#VVF_VALMOV#"
	cFiltrVVFS += "VVF_TOTSEG#VVF_TOTFRE#VVF_DESACE#VVF_VBAIPI#VVF_ALIIPI#VVF_VALIPI#"
	cFiltrVVFS += "VVF_VBAICM#VVF_ALIICM#VVF_TOTICM#VVF_ICMRET#VVF_NUMPED#VVF_TIPMOV"
	cFiltrVVG  := "VVG_PICOSB"
EndIf
If !(cPaisLoc == "BRA")
	cFiltrVVG += "VVG_VBAIPI#VVG_ALIIPI#VVG_VALIPI#VVG_VBAICM#VVG_ALIICM#VVG_ICMCOM#"
	cFiltrVVG += "VVG_VBICRT#VVG_ICMRET#VVG_PISENT#VVG_COFENT#VVG_VALDES#"
endif
//
// CAMPOS DE VISUALIZACAO DO FOLDER 1
//
aOrc := {}
aAdd(aOrc,{'MaFisRet(,"NF_VALMERC")',STR0031,0,"SF1->F1_VALMERC"})		//Valor Mercadorias
aAdd(aOrc,{'MaFisRet(,"NF_DESCONTO")',STR0032,0,"SF1->F1_DESCONT"})	//Desconto
aAdd(aOrc,{'MaFisRet(,"NF_SEGURO")',STR0033,0,"SF1->F1_SEGURO"})		//Seguro
aAdd(aOrc,{'MaFisRet(,"NF_DESPESA")',STR0034,0,"SF1->F1_DESPESA"})		//Despesa
aAdd(aOrc,{'MaFisRet(,"NF_FRETE")',STR0035,0,"SF1->F1_FRETE"})			//Frete
If (cPaisLoc == "BRA")
	aAdd(aOrc,{'MaFisRet(,"NF_VALICM")',STR0036,0,"SF1->F1_VALICM"})	//ICMS
	aAdd(aOrc,{'MaFisRet(,"NF_VALSOL")',STR0037,0,"SF1->F1_ICMSRET"})	//ICMS ST
endif
aAdd(aOrc,{'MaFisRet(,"NF_TOTAL")',STR0038,0,"SF1->F1_VALBRUT"})		//Total
//
// PONTO DE ENTRADA PARA ALTERACAO DO VETOR aOrc
//
If ExistBlock("VX000MF1")
	ExecBlock("VX000MF1",.f.,.f.)
EndIf
//
aCpoEncS  := {} // ARRAY DE CAMPOS DA ENCHOICE
//
While !Eof().and.(x3_arquivo=="VVF")
	If X3USO(x3_usado).and.cNivel>=x3_nivel .and. !(alltrim(x3_Campo) $ cFiltrVVFS)
		AADD(acpoEncS,x3_campo)
	EndIf
	If Inclui
		&("M->"+x3_campo):= CriaVar(x3_campo)
	Else
		If x3_context == "V"
			&("M->"+x3_campo):= &(X3_RELACAO)
		Else
			&("M->"+x3_campo):= &("VVF->"+x3_campo)
		EndIf
	EndIf
	DbSkip()
EndDo
If lImpXml
	M->VVF_CLIFOR := "F"
	M->VVF_FORPRO := "0"
	M->VVF_DATEMI := dEmissao
	M->VVF_OPEMOV := "0" 
	M->VVF_DATMOV := dDataBase                                                
	M->VVF_SITNFI := "1"                                                                                                             
	M->VVF_NUMNFI := cNF_XML
	M->VVF_SERNFI := cSerie_XML
	M->VVF_CODFOR := SA2->A2_COD
	M->VVF_LOJA   := SA2->A2_LOJA
	M->VVF_NOMFOR := SA2->A2_NOME
	M->VVF_FORPAG := cCondicao
  	M->VVF_NATURE := cNaturez 
  	M->VVF_CHVNFE := cChNFe 
EndIf
M->VVF_OPEMOV := cX0OpeMov
//#####################################
//# Cria aHeader e aCols da GetDados  #
//#####################################
nUsadoV:=0
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("VVG")
aHeaderV:={}
While !Eof().And.(x3_arquivo=="VVG")
	If (X3USO(x3_usado) .And. cNivel>=x3_nivel .and. !alltrim(x3_Campo) $ cFiltrVVG);
		.or. ( alltrim(x3_Campo) == "VVG_CHAINT" )
		nUsadoV:=nUsadoV+1
		Aadd(aHeaderV,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal,x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context } )
	EndIf
	If Inclui
		&("M->"+x3_campo) := CriaVar(x3_campo)
	EndIf
	DbSkip()
EndDo
//  CRIA ACOLS

If lImpXml

	aColsV := { Array(nUsadoV+1) }
	aColsV[1,nUsadoV+1] := .F.

	DBSelectArea("SB1")
	DBSetOrder(7)
	DBSeek(xFilial("SB1")+cGruVei+VV1->VV1_CHAINT)
	DBSetOrder(1)
	cTESEnt := MaTesInt(1,Alltrim(cOper),SA2->A2_COD,SA2->A2_LOJA,"F",SB1->B1_COD)

	M->VVG_CHASSI := VV1->VV1_CHASSI
	M->VVG_CHAINT := VV1->VV1_CHAINT
	M->VVG_ESTVEI := VV1->VV1_ESTVEI
	M->VVG_LOCPAD := VV1->VV1_LOCPAD
	M->VVG_CODORI := VV1->VV1_CODORI
	M->VVG_SITTRI := IIF(VV1->VV1_PROVEI=="1","0","1")
	M->VVG_VALUNI := nTValMerc
	M->VVG_CODTES := cTesEnt 
	M->VVG_VBAIPI := val(nBaseIPI)
	M->VVG_ALIIPI := val(nAliIPI)
	M->VVG_VALIPI := val(nValIPI)
	M->VVG_VBAICM := val(nBaseICM)
	M->VVG_ALIICM := val(nAliICM) 
	M->VVG_ICMCOM := val(nValICM) 
	M->VVG_VBICRT := val(nBICMST)
	M->VVG_ICMRET := val(nValST) 
	
	For nCntFor:=1 to nUsadoV
		aColsV[1,nCntFor]:=CriaVar(aHeaderV[nCntFor,2])
	Next
	
	M->VVG_OPER   := Alltrim(cOper) 
	aColsV[1,FG_POSVAR("VVG_CHASSI","aHeaderV")] := M->VVG_CHASSI
	aColsV[1,FG_POSVAR("VVG_CHAINT","aHeaderV")] := M->VVG_CHAINT
	aColsV[1,FG_POSVAR("VVG_ESTVEI","aHeaderV")] := M->VVG_ESTVEI
	aColsV[1,FG_POSVAR("VVG_LOCPAD","aHeaderV")] := M->VVG_LOCPAD
	aColsV[1,FG_POSVAR("VVG_SITTRI","aHeaderV")] := M->VVG_SITTRI
	aColsV[1,FG_POSVAR("VVG_VALUNI","aHeaderV")] := M->VVG_VALUNI
	aColsV[1,FG_POSVAR("VVG_OPER","aHeaderV")]   := M->VVG_OPER  
	aColsV[1,FG_POSVAR("VVG_CODTES","aHeaderV")] := M->VVG_CODTES   
	aColsV[1,FG_POSVAR("VVG_CODORI","aHeaderV")] := M->VVG_CODORI   
	aColsV[1,FG_POSVAR("VVG_VBAIPI","aHeaderV")] :=	M->VVG_VBAIPI
	aColsV[1,FG_POSVAR("VVG_ALIIPI","aHeaderV")] :=	M->VVG_ALIIPI
	aColsV[1,FG_POSVAR("VVG_VALIPI","aHeaderV")] :=	M->VVG_VALIPI
	aColsV[1,FG_POSVAR("VVG_VBAICM","aHeaderV")] :=	M->VVG_VBAICM
	aColsV[1,FG_POSVAR("VVG_ALIICM","aHeaderV")] :=	M->VVG_ALIICM
	aColsV[1,FG_POSVAR("VVG_ICMCOM","aHeaderV")] :=	M->VVG_ICMCOM
	aColsV[1,FG_POSVAR("VVG_VBICRT","aHeaderV")] :=	M->VVG_VBICRT
	aColsV[1,FG_POSVAR("VVG_ICMRET","aHeaderV")] :=	M->VVG_ICMRET

Else

	If INCLUI
		aColsV := { Array(nUsadoV+1) }
		aColsV[1,nUsadoV+1] := .F.
		For nCntFor:=1 to nUsadoV
			aColsV[1,nCntFor]:=CriaVar(aHeaderV[nCntFor,2])
		Next
	Else
		aColsV:={}
		dbSelectArea("VVG")
		dbSetOrder(1)
		dbSeek(xFilial("VVG")+VVF->VVF_TRACPA)
		While !eof() .and. VVG->VVG_FILIAL == xFilial("VVG");
			.and. VVF->VVF_TRACPA == VVG->VVG_TRACPA
			AADD(aColsV,Array(nUsadoV+1))
			For nCntFor:=1 to nUsadoV
				aColsV[Len(aColsV),nCntFor] := FieldGet(FieldPos(aHeaderV[nCntFor,2]))
				If aHeaderV[nCntFor,2]  <> "V"
					&("M->"+aHeaderV[nCntFor,2]) := FieldGet(FieldPos(aHeaderV[nCntFor,2]))
				EndIf
			Next
			aColsV[Len(aColsV),nUsadoV+1]:=.F.
			DbSkip()
		EndDo
	EndIf
EndIf
// ZERA A PILHA FISCAL
MaFisEnd()
//
If !lVX000Auto
	//####################################################
	//# Monta condicao de pagamento e dados da NF        #
	//####################################################
	If !INCLUI
		VX000LOADCP()
		VX000LOADNF()
	EndIf
	// FUNCOES DE TECLA
	SETKEY(VK_F4,{||VX000KEYF4()})
	// FUNCOES DE CONTROLE DE EVENTOS DA GETDADOS
	// VERIFICA A LINHA INTEIRA DA ACOLS (CHAMADA NA TROCA ENTRE LINHAS)
	cLinOk        :="VX000LINOK()"
	// VERIFICA CADA UM DOS CAMPOS (CHAMADA NA TROCA ENTRE CAMPOS)
	cFieldOk      :="VX000FIELDOK()"
	// VERIfICA TODA A ACOLS
	cTudoOk		  :="VX000TUDOK()"
	// COPIA VETORES DA ACOLS MONTADA PARA AS VARIAVEIS PADRAO DA ACOLS
	aCols	:= aClone(aColsV)
	aHeader	:= aClone(aHeaderV)
	// MONTAGEM DA TELA
	// VARIAVEIS PARA DIVISAO DAS LINHAS NA ABA UM DO FOLDER
	dy5 := (aPosAba1[1,4] - aPosAba1[1,2])/5	// STEP DA POSICAO INICIAL
	sl5 := (aPosAba1[2,4] - aPosAba1[2,2])/5	// LARGURA DA CELULA
	sc5 :=  aPosAba1[2,3] - aPosAba1[2,1]			// COMPRIMENTO DA CELULA
	//#############################################################################
	//# Monta a tela da nota fiscal de entrada enchoice + acols + folders         #
	//#############################################################################
	DEFINE MSDIALOG oDlg FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] TITLE (cCadastro) Of oMainWnd PIXEL STYLE DS_MODALFRAME STATUS // Documento de Entrada
	oDlg:lEscClose := .F.
	//#############
	//# ENCHOICE  #
	//#############
	aCombo := {"1="+STR0004,"0="+STR0005} //Sim - Nao
	dyc7 := (aPosAbaCab[1,4] - aPosAbaCab[1,2])/7	// STEP DA POSICAO INICIAL
	scc7 := aPosAbaCab[2,3] - aPosAbaCab[2,1]		// COMPRIMENTO DA CELULA
	spc := 45
	If cX0OpeMov $ "245" // remessa / consignacao / devolucao
		M->VVF_CLIFOR := "C"
	Else
		if cX0OpeMov $ "78" // retorno de remessa / retorno de consignacao 
			M->VVF_CLIFOR := "C"
		Else
			M->VVF_CLIFOR := "F"
		Endif
	Endif
	// L I N H A  1
	If cX0OpeMov $ "0" 
		cCFWhen := .f.
	Else
		cCFWhen := .t.
	Endif	
	FSX_POSCPO("VVF_CLIFOR","oSayE12",aPosAbaCab[1,1],aPosAbaCab[1,2],spc,"aCliFor",,,,,"oGetE12",cCFWhen)
	FSX_POSCPO("VVF_FORPRO","oSayE11",aPosAbaCab[1,1],aPosAbaCab[1,2]+2.5*dyc7,spc,"aCombo",,,,,"oGetE11")
	//	FSX_POSCPO("VVF_DATMOV","oSayE12",aPosAbaCab[1,1],aPosAbaCab[1,2]+2.5*dyc7,spc)
	FSX_POSCPO("VVF_DATEMI","oSayE13",aPosAbaCab[1,1],aPosAbaCab[1,2]+5*dyc7,spc,,,,,,"oGetE13")
	// L I N H A  2
//	If cX0OpeMov $ "245" // remessa / consignacao / devolucao

	
	If !cX0OpeMov $ "0" 
		FSX_POSCPO("VVF_CODFOR","oSayE21",aPosAbaCab[2,1],aPosAbaCab[2,2],;
		spc,,RetTitle("VV0_CODCLI"),"SA1",,,"oGetE21")
		FSX_POSCPO("VVF_CODFOR","oSayE34",aPosAbaCab[2,1],aPosAbaCab[2,2],;
		spc,,RetTitle("VVF_CODFOR"),"SA2",,,"oGetE21")
		FSX_POSCPO("VVF_LOJA",	"oSayE22",aPosAbaCab[2,1],aPosAbaCab[2,2]+2.5*dyc7,;
		spc,,RetTitle("A1_LOJA"),,,,"oGetE22")
		FSX_POSCPO("VVF_NOMFOR","oSayE23",aPosAbaCab[2,1],aPosAbaCab[2,2]+5*dyc7,;
		spc,,STR0097,,,,"oGetE23")
		oSayE34:lVisible := .f.
    Else
		FSX_POSCPO("VVF_CODFOR","oSayE34",aPosAbaCab[2,1],aPosAbaCab[2,2],;
		spc,,RetTitle("VVF_CODFOR"),"SA2",,,"oGetE21")
		FSX_POSCPO("VVF_LOJA",	"oSayE22",aPosAbaCab[2,1],aPosAbaCab[2,2]+2.5*dyc7,;
		spc,,RetTitle("A1_LOJA"),,,,"oGetE22")
		FSX_POSCPO("VVF_NOMFOR","oSayE23",aPosAbaCab[2,1],aPosAbaCab[2,2]+5*dyc7,;
		spc,,STR0097,,,,"oGetE23")
    Endif
	// L I N H A  3
	FSX_POSCPO("VVF_NUMNFI","oSayE31",aPosAbaCab[3,1],aPosAbaCab[3,2],spc,,,,,,"oGetE31")
	FSX_POSCPO("VVF_SERNFI","oSayE32",aPosAbaCab[3,1],aPosAbaCab[3,2]+2.5*dyc7,spc,,,,,,"oGetE32")
	FSX_POSCPO("VVF_NUMPED","oSayE33",aPosAbaCab[3,1],aPosAbaCab[3,2]+5*dyc7,spc,,,,,,"oGetE33")
	// L I N H A  4
	FSX_POSCPO("VVF_FORPAG","oSayE41",aPosAbaCab[4,1],aPosAbaCab[4,2],spc,,,,,,"oGetE41")
	FSX_POSCPO("VVF_DESFPG","oSayE42",aPosAbaCab[4,1],aPosAbaCab[4,2]+2.5*dyc7,spc,,,,,,"oGetE42")
	FSX_POSCPO("VVF_NATURE","oSayE43",aPosAbaCab[4,1],aPosAbaCab[4,2]+5*dyc7,spc,,,,,,"oGetE43")
	// L I N H A  5
	FSX_POSCPO("VVF_CODBCO","oSayE51",aPosAbaCab[5,1],aPosAbaCab[5,2],spc,,,,,,"oGetE51")
	FSX_POSCPO("VVF_CODAGE","oSayE52",aPosAbaCab[5,1],aPosAbaCab[5,2]+2.5*dyc7,spc,,,,,,"oGetE52")
	FSX_POSCPO("VVF_CODCOM","oSayE53",aPosAbaCab[5,1],aPosAbaCab[5,2]+5*dyc7,spc,,,,,,"oGetE53")
	// L I N H A  6
	FSX_POSCPO("VVF_DESACE","oSayE61",aPosAbaCab[6,1],aPosAbaCab[6,2],spc,,,,,,"oGetE61")
	FSX_POSCPO("VVF_TRANSP","oSayE62",aPosAbaCab[6,1],aPosAbaCab[6,2]+2.5*dyc7,spc,,,,,,"oGetE62")
	FSX_POSCPO("VVF_ESPEC1","oSayE63",aPosAbaCab[6,1],aPosAbaCab[6,2]+5*dyc7,spc,,,,,,"oGetE63")
	// L I N H A  7
	FSX_POSCPO("VVF_VOLUM1","oSayE71",aPosAbaCab[7,1],aPosAbaCab[7,2],spc,,,,,,"oGetE71")
	FSX_POSCPO("VVF_PLIQUI","oSayE72",aPosAbaCab[7,1],aPosAbaCab[7,2]+2.5*dyc7,spc,,,,,,"oGetE72")
	FSX_POSCPO("VVF_PBRUTO","oSayE73",aPosAbaCab[7,1],aPosAbaCab[7,2]+5*dyc7,spc,,,,,,"oGetE73")
	// L I N H A  8
	FSX_POSCPO("VVF_ESPECI","oSayE81",aPosAbaCab[8,1],aPosAbaCab[8,2],spc,,,,,,"oGetE81")
	//
	oSayE71 := TSay():New(aPosAbaCab[8,1],aPosAbaCab[8,2]+2.5*dyc7,{|| RetTitle("VVF_OBSERV") },oDlg,,oFnt3,,,,.t.,IIf(X3Obrigat("VVF_OBSMEM"),CLR_HBLUE,CLR_BLACK),,spc,8)
	If INCLUI
		@ aPosAbaCab[8,1],aPosAbaCab[8,2]+2.5*dyc7+spc GET oVVFObsMem VAR M->VVF_OBSERV OF oDlg MEMO SIZE (aPosAbaCab[5,2]+2*dyc7)-(aPosAbaCab[7,2]+spc)-5,025 PIXEL MEMO
	Else
		@ aPosAbaCab[8,1],aPosAbaCab[8,2]+2.5*dyc7+spc GET oVVFObsMem VAR M->VVF_OBSERV OF oDlg MEMO SIZE (aPosAbaCab[5,2]+2*dyc7)-(aPosAbaCab[7,2]+spc)-5,025 PIXEL READONLY MEMO
	EndIf
	//
	oSayE71 := TSay():New(aPosAbaCab[8,1],aPosAbaCab[8,2]+5*dyc7,{|| RetTitle("VVF_OBSENF") },oDlg,,oFnt3,,,,.t.,IIf(X3Obrigat("VVF_OBSMNF"),CLR_HBLUE,CLR_BLACK),,spc,8)
	If INCLUI
		@ aPosAbaCab[8,1],aPosAbaCab[8,2]+5*dyc7+spc GET oVVFObsMem VAR M->VVF_OBSENF OF oDlg MEMO SIZE (aPosAbaCab[5,2]+2*dyc7)-(aPosAbaCab[7,2]+spc)-5,025 PIXEL MEMO
	Else
		@ aPosAbaCab[8,1],aPosAbaCab[8,2]+5*dyc7+spc GET oVVFObsMem VAR M->VVF_OBSENF OF oDlg MEMO SIZE (aPosAbaCab[5,2]+2*dyc7)-(aPosAbaCab[7,2]+spc)-5,025 PIXEL READONLY MEMO
	EndIf
	// L I N H A  9
	FSX_POSCPO("VVF_CHVNFE","oSayE91",aPosAbaCab[9,1],aPosAbaCab[9,2],spc)
	
	 _nii := 0
	If At("VVF_TOTFRE",cFiltrVVFS) <> 0
		FSX_POSCPO("VVF_TOTFRE","oSayE101",aPosAbaCab[10,1],aPosAbaCab[10,2],spc)
		_nii := 1
	EndIf

	if M->VVF_FORPRO == "1" .or. INCLUI
		if _nii == 1 
			if VVF->(FieldPos("VVF_MENPAD")) > 0    
				FSX_POSCPO("VVF_MENPAD","oSayE102",aPosAbaCab[11,1],aPosAbaCab[11,2],spc,,,,,,"oGetE101")
			Endif	
			if VVF->(FieldPos("VVF_MENNOT")) > 0
				FSX_POSCPO("VVF_MENNOT","oSayE103",aPosAbaCab[11,1],aPosAbaCab[11,2]+2.5*dyc7,spc,,,,,,"oGetE103")
			Endif	
		Else
			if VVF->(FieldPos("VVF_MENPAD")) > 0
				FSX_POSCPO("VVF_MENPAD","oSayE102",aPosAbaCab[10,1],aPosAbaCab[10,2],spc,,,,,,"oGetE101")
			Endif	
			if VVF->(FieldPos("VVF_MENNOT")) > 0
				FSX_POSCPO("VVF_MENNOT","oSayE103",aPosAbaCab[11,1],aPosAbaCab[11,2],spc,,,,,,"oGetE103")
			Endif	
		Endif	
	Endif
	
	//#############################################################################
	//# GETDADOS                                                                  #
	//#############################################################################
	oGetDados := MsGetDados():New(aPosObj[2,1]+005,aPosObj[2,2],aPosObj[2,3],;
	aPosObj[2,4],nOpc,cLinOK,cTudoOk,"",;
	IIf(nOpc>2 .and. nOpc<5,.t.,.f.),,,,,cFieldOk,,,,oDlg)
	//
	oGetDados:oBrowse:bDelete := {|| VX000DLIN(.t.),oGetDados:oBrowse:Refresh() }
	//
	oFolder := TFolder():New(aPosObj[3,1],aPosObj[3,2],aTitulo,{},;
	oDlg,,,,.t.,.f.,aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1])
	//#############################################################################
	//# FOLDER                                                                    #
	//#############################################################################
	// A B A  1
	@ aPosAba1[1,1],aPosAba1[1,2] LISTBOX olBox FIELDS HEADER ;
	OemToAnsi(STR0006), OemToAnsi(STR0007) COLSIZES sl5*2, sl5*2 ;
	SIZE aPosAba1[5,4] - aPosAba1[1,2], aPosAba1[5,3] - aPosAba1[1,1] ;
	OF oFolder:aDialogs[1] PIXEL  // Descricao Valor
	//
	olBox:SetArray(aOrc)
	//
	olBox:bLine := { || {  aOrc[olBox:nAt,2] , ;
	FG_AlinVlrs(Transform(aOrc[olBox:nAt,3],"@E 999,999,999.99")) }}
	// A B A  2
	oSay21 := TSay():New(aPosAba1[1,1],aPosAba1[1,2],;
	{|| STR0008 },oFolder:aDialogs[2],,oFnt1,,,,.t.,CLR_BLUE,,sl5,sc5)  //Data Inicial
	//
	oDatIni:= TGet():New(aPosAba1[1,1],aPosAba1[1,2]+dy5,;
	{|u| If(PCount()>0,dDataIni:=u,dDataIni)}, oFolder:aDialogs[2],sl5,sc5,;
	"@D",,,,,,,.T.,,,,,,,,,,"dDataIni")
	//
	oSay22 := TSay():New(aPosAba1[2,1],aPosAba1[2,2],;
	{|| STR0009 },oFolder:aDialogs[2],,oFnt1,,,,.t.,CLR_BLUE,,sl5,sc5) //Dias 1a.Parc
	//
	oDias1P:= TGet():New(aPosAba1[2,1],aPosAba1[2,2]+dy5,;
	{|u| IIf(PCount()>0,nDias1P:=u,nDias1P)}, oFolder:aDialogs[2],sl5,sc5,;
	"@E 9999",,,,,,,.T.,,,,,,,,,,"nDias1P")
	//
	oSay23 := TSay():New(aPosAba1[3,1],aPosAba1[3,2],;
	{|| STR0010 },oFolder:aDialogs[2],,oFnt1,,,,.t.,CLR_BLUE,,sl5,sc5) //Parcelas
	//
	oParcel:= TGet():New(aPosAba1[3,1],aPosAba1[3,2]+dy5,;
	{|u| If(PCount()>0,nParcel:=u,nParcel)}, oFolder:aDialogs[2],sl5,sc5,;
	"@E 9999",,,,,,,.T.,,,,,,,,,,"nParcel")
	//
	oSay24 := TSay():New(aPosAba1[4,1],aPosAba1[4,2],;
	{|| STR0011 },oFolder:aDialogs[2],,oFnt1,,,,.t.,CLR_BLUE,,sl5,sc5) //Intervalo
	//
	oInterv:= TGet():New(aPosAba1[4,1],aPosAba1[4,2]+dy5,;
	{|u| If(PCount()>0,nInterv:=u,nInterv)}, oFolder:aDialogs[2],sl5,sc5,;
	"@E 9999",,,,,,,.T.,,,,,,,,,,"nInterv")
	// BOTOES DO COMO PAGAR
	oBtnCalc:=tButton():New(aPosAba1[1,1],aPosAba1[1,2]+2*dy5,STR0012,;
	oFolder:aDialogs[2],{||VX000CANPAR(1),VX000ATUCP()},sl5,sc5,,,,.T.) //Calcular
	oBtnDesf:=tButton():New(aPosAba1[2,1],aPosAba1[2,2]+2*dy5,STR0013,;
	oFolder:aDialogs[2],{||VX000CANPAR(0)},sl5,sc5,,,,.T.)//Desfazer
	// LISTBOX DO COMO PAGAR
	@ aPosAba1[1,1],aPosAba1[1,2]+3*dy5 LISTBOX oLbParc FIELDS HEADER ;
	STR0014,STR0007	COLSIZES 40,50 SIZE 2*dy5 , aPosAba1[5,3]-aPosAba1[1,1];
	OF oFolder:aDialogs[2] PIXEL ON DBLCLICK VX000ALTFIN(oLbParc:nAt) //data - Valor
	//
	oLbParc:SetArray(aIteParc)
	//
	oLbParc:bLine := { || { dToc(aIteParc[oLbParc:nAt,1]),;
	Transform(aIteParc[oLbParc:nAt,2],"@E 999,999,999.99")}}
	//
	// INICIALMENTE APENAS O CABECALHO DA TELA ESTARA HABILITADA QUANDO FOR INCLUSAO
	If INCLUI
		If !lImpXml
			oGetDados:disable()
			oFolder:disable()
		Endif	
	Else
		oBtnCalc:disable()
		oBtnDesf:disable()
	EndIf
	//
	oDatIni:disable()
	oDias1P:disable()
	oParcel:disable()
	oInterv:disable()
	//
	ACTIVATE MSDIALOG oDlg ON INIT ( EnchoiceBar(oDlg,{|| lRet := IIf(VX000TUDOK(nOpc),VX000GRV(nOpc,cX0OpeMov,xSX5NumNota),.f.)},{|| IIf(VX000TSAIR(nOpc,cX0OpeMov),(nOpca:=0,oDlg:End()),.t.)},,aNewBot), VX000RDVFor() )
	//
Else
	lRet := .t.
	//################################################################
	//# Monta Enchoice e GetDados automaticamente para a integracao  #
	//################################################################
	aCols	:= {}
	aHeader	:= aClone(aHeaderV)
	If EnchAuto("VVF",aAutoCab)
		MsGetDAuto(aAutoItens,"VX000LINOK",{|| VX000TUDOK(nOpc).And.VX000GRV(nOpc,cX0OpeMov,xSX5NumNota)},	aAutoCab,nOpc)
	EndIf
EndIf
//
SET KEY VK_F4 TO
Return lRet

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡…o    |VX000LOADNF | Autor | Luis Delorme          | Data | 20/12/08 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡…o | Traz dados do folder 1 (dados da nf)                         |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000LOADNF()
Local nCntFor
//
If VVF->VVF_SITNFI == "0" // Nf Cancelada
	set delete off
Endif
//
if VVF->(FieldPos("VVF_RECSF1")) > 0 .and. VVF->VVF_RECSF1 > 0 
	DBSelectArea("SF1")
	DbGoTo(VVF->VVF_RECSF1)
Else
	DBSelectArea("SF1")
	DBSetOrder(1)
	DBSeek(xFilial("SF1")+VVF->VVF_NUMNFI+VVF->VVF_SERNFI+VVF->VVF_CODFOR+VVF->VVF_LOJA)
Endif
for nCntFor := 1 to Len(aOrc)
	aOrc[nCntFor,3] := &(aOrc[nCntFor,4])
next
//
If VVF->VVF_SITNFI == "0" // Nf Cancelada
	set delete on
Endif
//
Return

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡…o    |VX000LOADCP | Autor | Luis Delorme          | Data | 20/12/08 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡…o | Traz dados do folder 2 (dados do como pagar)                 |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000LOADCP()
//
aIteParc := {}
//
set delete off
DBSelectArea("SF1")
DBSetOrder(1)
If DBSeek(xFilial("SF1")+VVF->VVF_NUMNFI+VVF->VVF_SERNFI)
	//
	cAlSE2 := "SQLSE2"
	cQuery := "SELECT SE2.E2_VENCREA, SE2.E2_VALOR "
	cQuery += "FROM "+RetSqlName("SE2")+" SE2 "
	cQuery += "WHERE SE2.E2_FILIAL = '"+xFilial("SE2")+"' AND "
	cQuery += "SE2.E2_PREFIXO = '"+SF1->F1_PREFIXO+"' AND "
	cQuery += "SE2.E2_NUM = '"+VVF->VVF_NUMNFI+"' AND "
	cQuery += "SE2.E2_FORNECE = '"+VVF->VVF_CODFOR+"' AND "
	cQuery += "SE2.E2_LOJA = '"+VVF->VVF_LOJA+"' AND "
	cQuery += "SE2.D_E_L_E_T_"+IIf(VVF->VVF_SITNFI =="0","<>","=")+"' ' "
	cQuery += "ORDER BY SE2.E2_VENCREA"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAlSE2, .F., .T. )
	While !( cAlSE2 )->( Eof() )
		aAdd(aIteParc,{ stod( ( cAlSE2 )->( E2_VENCREA )), ( cAlSE2 )->( E2_VALOR ) } )
		( cAlSE2 )->( DBSkip() )
	EndDo
	( cAlSE2 )->( dbCloseArea() )
	//
EndIf
If Empty(aIteParc)
	aAdd(aIteParc,{ ctod(""), 0 })
EndIf
set delete on
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡…o    |VX000VLDENC | Autor | Luis Delorme          | Data | 20/12/08 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡…o | Rotina de validacao da ENCHOICE                              |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000VLDENC()
//
Local nCntFor
Local lForn := .f.
Local aFilAtu      := FWArrFilAtu()
Local cBkpFilAnt  := cFilAnt
Local nCont       := 0
Local aSM0         := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. )

//
// INICIALIZA CODIGO DO FORNECEDOR
If ReadVar() == "M->VVF_CODFOR"
	If !Empty(M->VVF_CLIFOR)
		cCliForA := M->VVF_CLIFOR
	Endif
	If !Empty(M->VVF_CODFOR)
//		If cX0OpeMov $ "245"  .or. (cX0OpeMov $ "78" .and. cCliForA == "C")
		If cCliForA == "C"
			DBSelectArea("SA1")
			DBSetOrder(1)
			If !DbSeek(xFilial("SA1")+M->VVF_CODFOR+Alltrim(SA1->A1_LOJA)).and.;
				!DbSeek(xFilial("SA1")+M->VVF_CODFOR)
				Return .f.
			EndIf
		Else
			DBSelectArea("SA2")
			DBSetOrder(1)
			If !DbSeek(xFilial("SA2")+M->VVF_CODFOR+Alltrim(SA2->A2_LOJA)).and.;
				!DbSeek(xFilial("SA2")+M->VVF_CODFOR)
				Return .f.
			EndIf
		EndIf
		M->VVF_LOJA := IIf(cCliForA == "C",SA1->A1_LOJA,SA2->A2_LOJA)
		lForn := .t.
	EndIf
EndIf
// INICIALIZA-SE A FUNCAO FISCAL ASSIM QUE O FORNECEDOR EH ESCOLHIDO
If ReadVar() == "M->VVF_LOJA" .or. lForn
	If Empty(M->VVF_LOJA)
		Return .t.
	EndIf
	If cCliForA == "C"
		DBSelectArea("SA1")
		DBSetOrder(1)
		If !DbSeek(xFilial("SA1")+M->VVF_CODFOR+M->VVF_LOJA)
			Return .f.
		EndIf
		if Empty(M->VVF_NATURE)
			if !Empty(GetNewPar("MV_NATVEIE",""))
				M->VVF_NATURE := Left( GetNewPar("MV_NATVEIE","") +space(20),TamSX3("VVF_NATURE")[1])
			elseif !Empty(SA1->A1_NATUREZ)
				M->VVF_NATURE := SA1->A1_NATUREZ
			endif
		endif
	Else
		DBSelectArea("SA2")
		DBSetOrder(1)
		If !DbSeek(xFilial("SA2")+M->VVF_CODFOR+M->VVF_LOJA)
			Return .f.
		EndIf
		if Empty(M->VVF_NATURE)
			if !Empty(GetNewPar("MV_NATVEIE",""))
				M->VVF_NATURE := Left( GetNewPar("MV_NATVEIE","") +space(20),TamSX3("VVF_NATURE")[1])
			elseif !Empty(SA2->A2_NATUREZ)
				M->VVF_NATURE := SA2->A2_NATUREZ
			endif
		endif
	EndIf
	M->VVF_NOMFOR := IIf(cCliForA == "C",SA1->A1_NOME,SA2->A2_NOME)
	If !MaFisFound('NF')
		If cCliForA == "F" .and. cX0OpeMov <> "5" 
			MaFisIni(M->VVF_CODFOR,M->VVF_LOJA,'F','N',,;
			MaFisRelImp("VEIXX000",{"VVF","VVG"}))
		ElseIf cCliForA == "C" .and. cX0OpeMov <> "5" 	
			MaFisIni(M->VVF_CODFOR,M->VVF_LOJA,'C','B',,;
			MaFisRelImp("VEIXX000",{"VVF","VVG"}))
		elseif cX0OpeMov $ "5" 	//  Devolucao
			MaFisIni(M->VVF_CODFOR,M->VVF_LOJA,'C','D',,;
			MaFisRelImp("VEIXX000",{"VVF","VVG"}))
		EndIf
		// HABILITA DIGITACAO DOS ITENS CASO A ROTINA NAO SEJA AUTOMATICA
		If !lVX000Auto .and. !lImpXml
			oGetDados:Enable()
			oFolder:Enable()
		EndIf
	Else
		MaFisRef("NF_CODCLIFOR","VVG00",M->VVF_CODFOR)
		MaFisRef("NF_LOJA","VVG00",M->VVF_LOJA)
		// CHAMAMOS A FUNCAO FIELDOK CADA VEZ QUE ALGUM
		// CAMPO QUE INTREFIRA NO FISCAL FOR ALTERADO
		if !lVX000Auto
			VX000FIELDOK()
		endif
	EndIf
	FG_Seek("SA6","M->VVF_CODBCO",1,.f.)
	M->VVF_CODAGE := SA6->A6_AGENCIA
	Return .t.
EndIf
// QUANDO DIGITAR A FORMA DE PAGAMENTO DEVEMOS ATUALIZAR
//O COMO PAGAR CASO A INTEGRACAO FISCAL EXISTA
If ReadVar() == "M->VVF_FORPAG"
	If !MaFisFound('NF')
		Return .t.
	Else
		VX000ATUCP()
	EndIf
EndIf
// DEVEMOS VERIFICAR SE JA FOI DADA ENTRADA DA NOTA DIGITADA
If ReadVar() == "M->VVF_NUMNFI" .OR. ReadVar() == "M->VVF_SERNFI" .OR. lVX000Auto
	If !Empty(M->VVF_NUMNFI) .AND. !Empty(M->VVF_SERNFI)
		aFil    := {}
		aAdd( aFil , { "  " , STR0015 })  //Compartilhado
		For nCont := 1 to Len(aSM0)
			cFilAnt := aSM0[nCont]
			aFilial := FWArrFilAtu(cEmpAnt,cFilAnt)
			aAdd( aFil , { cFilAnt , aFilial[5] })
		Next
		cFilAnt := cBkpFilAnt
		dbSelectArea("SF1")
		dbSetOrder(1)
		For nCntFor := 1 to Len(aFil)
			If dbSeek(aFil[nCntFor,1] + M->VVF_NUMNFI + M->VVF_SERNFI + ;
				M->VVF_CODFOR + M->VVF_LOJA)
				MsgInfo(STR0016,STR0017) //NF de Entrada ja existe para este fornecedor.","Atencao!
				Return .f.
				Exit
			EndIf
		Next
	EndIf
EndIf
//
Return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡…o    | VX000Inc   | Autor | Luis Delorme          | Data | 20/12/08 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡…o |  Funcao de Inclusao de Veiculos atraves da Entrada           |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000INC(cAlias,nReg,nOpc)
//
Local nCntFor
Local aSM0          := {}

// Desconsiderar CHASSI em branco
If Empty(M->VVG_CHASSI)
	Return .f.
EndIf
// Nao deixar alterar quando o Item for AMS - Veiculos SEM CHASSI ( VV1_GRASEV = '6' )
If FM_SQL("SELECT VV1.R_E_C_N_O_ FROM "+RetSqlName("VV1")+" VV1 WHERE VV1.VV1_FILIAL='"+xFilial("VV1")+"' AND VV1.VV1_CHASSI='"+aCols[n,FG_POSVAR("VVG_CHASSI")]+"' AND VV1.VV1_GRASEV='6' AND VV1.D_E_L_E_T_=' '") > 0
	Return .f.
EndIf
// TENTA PROCURAR O CHASSI NO CADASTRO SE ENCONTRAR VERIFICA SE JA NAO ESTA NO
// ESTOQUE CASO CONTRARIO CADASTRA O VEICULO CHAMANDO A FUNCAO DO VEIVA010
lAchou := FG_POSVEI("M->VVG_CHASSI","VV1->VV1_CHASSI")
If !lAchou
	// SE A ROTINA FOR AUTOMATICA NAO EH PERMITIDO CADASTRO DE VEICULOS
	If lVX000Auto
		Return .f.
	EndIf
	cChassi := M->VVG_CHASSI 			// preenchimento da variavel de integracao
	cTmpVarObs := M->VVF_OBSERV
	cChassiPre :=  cChassi
	lRetVA010 := VXA010I("VV1",,3)
	M->VVF_OBSERV := cTmpVarObs
	If !lRetVA010
		Return .f.
	Else
		M->VVG_CHASSI := VV1->VV1_CHASSI
		aCols[n,FG_POSVAR("VVG_CHASSI")] := M->VVG_CHASSI
	EndIf
Else
	If VV1->VV1_SITVEI == "8" // veiculo EM PEDIDO
		VXA010A("VV1",VV1->(RecNo()),3)
		DBSelectArea("SB1")
		DBSetOrder(7)
		If !DBSeek(xFilial("SB1")+cGruVei+VV1->VV1_CHAINT)
			Return .f.
		EndIf
	EndIf
EndIf
cChassi := M->VVG_CHASSI
If VV1->VV1_SITVEI <> "8" // Nao eh Agregacao/Desagregacao e o Veiculo nao eh EM PEDIDO
	FGX_AMOVVEI(xFilial("VV1"),cChassi)
EndIf
// ##########################################################
// # VERIFICA RESTRICOES DE MOVIMENTACAO PARA VALIDAR       #
// # SE O VEICULO PODE REALIZAR A ENTRADA                   #
// ##########################################################
//
//	SE A ULTIMA MOVIMENTACAO FOR DE ENTRADA NAO PODEMOS REALIZAR NENHUMA OUTRA ENTRADA
If VV1->VV1_ULTMOV == "E" .AND. !(FM_PILHA("VEIXA040")) //VEIXA040 = Agrega/Desagrega
	DBSelectArea("VVF")
	DBSetOrder(1)
	DBSeek(VV1->VV1_FILENT+VV1->VV1_TRACPA)
	Do Case
		Case VVF->VVF_OPEMOV=="0"
			cOpeTxt := STR0018	//COMPRA
		Case VVF->VVF_OPEMOV=="1"
			cOpeTxt := STR0019	//PED.FABRICA
		Case VVF->VVF_OPEMOV=="2"
			cOpeTxt := STR0020	//REMESSA
		Case VVF->VVF_OPEMOV=="3"
			cOpeTxt := STR0021	//TRANSFERENCIA
		Case VVF->VVF_OPEMOV=="4"
			cOpeTxt := STR0022	//CONSIGNACAO
		Case VVF->VVF_OPEMOV=="5"
			cOpeTxt := STR0023	//DEVOLUCAO
		Case VVF->VVF_OPEMOV=="6"
			cOpeTxt := STR0024	//FRETE
		Case VVF->VVF_OPEMOV=="7"
			cOpeTxt := STR0025	//RETORNO DE REMESSA
		Case VVF->VVF_OPEMOV=="8"
			cOpeTxt := STR0026	//RETORNO DE CONSIGNACAO
	EndCase
	//
	MsgStop(STR0027 + CHR(13) + CHR(10) + CHR(13) + CHR(10)+;
	STR0028+" " + cOpeTxt + "." +;
	CHR(13) + CHR(10) + CHR(13) + CHR(10) + STR0029+": " + VVF->VVF_FILIAL +;
	" "+STR0030+":" + Alltrim(VVF->VVF_NUMNFI)+"-"+Alltrim(VVF->VVF_SERNFI),STR0017)//Impossivel continuar. # A ultima movimentacao do veiculo foi uma ENTRADA por # Filial # NF # Atencao
	//
	Return .f.
EndIf

// VERIFICA RESTRICOES DA ENTRADA x SAIDA
If !(FM_PILHA("VEIXA006"))
	DBSelectArea("VV0")
	DBSetOrder(1)
	DBSeek(VV1->VV1_FILSAI+VV1->VV1_NUMTRA)
EndIf
//
DBSelectArea("SA1")
dbSetOrder(1)
SX2->(DBSeek("SA1"))
if SX2->X2_MODO == "E"
	SA1->(DBSeek(VV0->VV0_FILIAL+VV0->VV0_CODCLI+VV0->VV0_LOJA))
else
	SA1->(DBSeek(xFilial("SA1")+VV0->VV0_CODCLI+VV0->VV0_LOJA))
endif
//
cOpeTXT := " "
If  VV0->VV0_OPEMOV=="0"
	cOpeTxt := "VENDA"//VENDA
ElseIf VV0->VV0_OPEMOV=="1"
	cOpeTxt := "SIMULACAO"//SIMULACAO
Elseif VV0->VV0_OPEMOV=="2"
	cOpeTxt := STR0021//TRANSFERENCIA
ElseIf VV0->VV0_OPEMOV=="3"
	cOpeTxt := STR0020//REMESSA
ElseIf VV0->VV0_OPEMOV=="4"
	cOpeTxt := STR0023//DEVOLUCAO
ElseIf VV0->VV0_OPEMOV=="5"
	cOpeTxt :=  STR0022//CONSIGNACAO
ElseIf VV0->VV0_OPEMOV=="6"
	cOpeTxt := STR0025//RETORNO DE REMESSA
ElseIF  VV0->VV0_OPEMOV=="7"
	cOpeTxt := STR0026//RETORNO DE CONSIGNACAO
EndIf
// ABAIXO VERIFICAMOS SE TRATA-SE DE UMA MOVIMENTACAO DE SAIDA/ENTRADA
// PARA TRANSFERENCIA, REMESSA OU CONSIGNADO (RESPECTIVAMENTE)
lRemFilial = .f.
aSM0 := FWArrFilAtu(cEmpAnt,cFilAnt) // Filial Origem (Filial logada)
If !((VV0->VV0_OPEMOV = "2" .AND. cX0OpeMov == "3") .or.;
	(VV0->VV0_OPEMOV = "3" .AND. cX0OpeMov == "7") .or.;
	(VV0->VV0_OPEMOV = "5" .AND. cX0OpeMov == "8")) .and.;
	!(cX0OpeMov $ "01245")
	if ((cX0OpeMov == "3" .and. VV0->VV0_OPEMOV == "3") .or.;
		(cX0OpeMov == "4" .and. VV0->VV0_OPEMOV == "5") .or.;
		(cX0OpeMov == "7" .and. VV0->VV0_OPEMOV == "6") .or.;
		(cX0OpeMov == "8" .and. VV0->VV0_OPEMOV == "7") ) .and.;
		aSM0[18] == SA1->A1_CGC
		if !(FM_PILHA("VEIXA008"))
			MsgStop(STR0039+;
			" "+STR0040,STR0017) // Entradas por remessa, consignacao ou retornos entre filiais devem # ser realizadas na rotina de remessas entre filiais. # Atencao
			Return .f.
		else
			lRemFilial = .t.
		endif
	endif
	//
	if !lRemFilial
		MsgStop(STR0027 + CHR(13) + CHR(10) + CHR(13) + CHR(10) +;
		STR0041+" " + cOpeTxt + "." +;
		CHR(13) + CHR(10) + CHR(13) + CHR(10) + STR0029 +": " + VV0->VV0_FILIAL +;
		" "+STR0030+":" + Alltrim(VV0->VV0_NUMNFI) + "-" + Alltrim(VV0->VV0_SERNFI),STR0017) //Impossivel continuar.#  ultima movimentacao do veiculo foi uma SAIDA por #  "Filial: " + VV0->VV0_FILIAL # NF # atencao
		//
		Return .f.
	endif
EndIf
//
// VERIFICA SE O CHASSI JA FOI DIGITADO EM UMA LINHA ANTERIOR
//
For nCntFor := 1 to Len(aCols)
	If !aCols[nCntFor,len(aHeader)+1]
		If nCntFor # n .and. aCols[nCntFor,FG_POSVAR("VVG_CHASSI")] == M->VVG_CHASSI
			MsgInfo(STR0042)//Chassi ja digitado.
			M->VVG_CHAINT := ""
			aCols[n,FG_POSVAR("VVG_CHAINT")] := ""
			M->VVG_CODTES := ""
			aCols[n,FG_POSVAR("VVG_CODTES")] := ""
			Return .f.
		EndIf
	EndIf
Next
// #######################################################
// # FIM DAS VERIFICACOES DE RESTRICOES DE MOVIMENTACAO  #
// # PARA VALIDAR SE O VEICULO PODE REALIZAR A ENTRADA   #
// #######################################################
If cX0OpeMov $ "0178"
	cTipoMov := "N"
ElseIf cX0OpeMov == "2"
	cTipoMov := "R"
ElseIf cX0OpeMov == "3"
	cTipoMov := "T"
ElseIf cX0OpeMov == "4"
	cTipoMov := "C"
else
	cTipoMov := "X" // TODO: nao tem tes padrao para os retornos
EndIf
// SUGERE ALMOXARIFADO
VX000ALMVEI()
//
DBSelectArea("SB1")
DBSetOrder(7)
DBSeek(xFilial("SB1")+cGruVei+VV1->VV1_CHAINT)
// SETA VARIAVEL FISCAL
MaFisRef("IT_PRODUTO","VVG00",SB1->B1_COD)
// PREENCHE OS CAMPOS LIGADOS AO VEICULO
DBSelectArea("VV1")
DBSetOrder(2)
DBSeek(xFilial("VV1")+cChassi)

dbSelectArea("SB1")
dbSetOrder(7)
if dbSeek(xFilial("SB1")+cGruVei+VV1->VV1_CHAINT)
	acols[n,FG_POSVAR("VVG_SITTRI")] := SB1->B1_ORIGEM
	M->VVG_SITTRI := SB1->B1_ORIGEM
endif
M->VVG_CHASSI := VV1->VV1_CHASSI
aCols[n,FG_POSVAR("VVG_CHASSI")] := VV1->VV1_CHASSI
M->VVG_CHAINT := VV1->VV1_CHAINT
aCols[n,FG_POSVAR("VVG_CHAINT")] := VV1->VV1_CHAINT
M->VVG_ESTVEI := VV1->VV1_ESTVEI
acols[n,FG_POSVAR("VVG_ESTVEI")] := VV1->VV1_ESTVEI
M->VVG_CODORI := VV1->VV1_CODORI
acols[n,FG_POSVAR("VVG_CODORI")] := VV1->VV1_CODORI
M->VVG_LOCPAD := VV1->VV1_LOCPAD
acols[n,FG_POSVAR("VVG_LOCPAD")] := VV1->VV1_LOCPAD

If VV1->(FieldPos("VV1_CONTA")) > 0
	If !Empty(VV1->VV1_CONTA)
		If FG_POSVAR("VVG_CONTA") > 0 .and. Empty(acols[n,FG_POSVAR("VVG_CONTA")])
			M->VVG_CONTA := acols[n,FG_POSVAR("VVG_CONTA")] := VV1->VV1_CONTA
		EndIf
	EndIf
	If !Empty(VV1->VV1_CC)
		If FG_POSVAR("VVG_CENCUS") > 0 .and. Empty(acols[n,FG_POSVAR("VVG_CENCUS")])
			M->VVG_CENCUS := acols[n,FG_POSVAR("VVG_CENCUS")] := VV1->VV1_CC
		EndIf
	EndIf
	If !Empty(VV1->VV1_ITEMCC)
		If FG_POSVAR("VVG_ITEMCT") > 0 .and. Empty(acols[n,FG_POSVAR("VVG_ITEMCT")])
			M->VVG_ITEMCT := acols[n,FG_POSVAR("VVG_ITEMCT")] := VV1->VV1_ITEMCC
		EndIf
	EndIf
	If !Empty(VV1->VV1_CLVL)
		If FG_POSVAR("VVG_CLVL") > 0 .and. Empty(acols[n,FG_POSVAR("VVG_CLVL")])
			M->VVG_CLVL := acols[n,FG_POSVAR("VVG_CLVL")] := VV1->VV1_CLVL
		EndIf
	EndIf
EndIf

// VERIFICA SE EXISTE AVALIACAO VALIDA E ALTERA PRECO DE COMPRA
if cX0OpeMov == "0"
	DBSelectArea("VAZ")
	DBSetOrder(1)
	DBSeek(xFilial("VAZ") + acols[n,FG_POSVAR("VVG_CHASSI")])
	while xFilial("VAZ") + acols[n,FG_POSVAR("VVG_CHASSI")] == VAZ->VAZ_FILIAL + VAZ->VAZ_CHASSI
		if VAZ->VAZ_APROVA == "1" .or. VAZ->VAZ_APROVA == "2"
			M->VVG_VALUNI := VAZ->VAZ_VALCOM
			acols[n,FG_POSVAR("VVG_VALUNI")] := M->VVG_VALUNI
			MaFisRef("IT_PRCUNI","VVG00",M->VVG_VALUNI)
			MaFisRef("IT_VALMERC","VVG00",M->VVG_VALUNI)
		endif
		DBSkip()
	enddo
endif



Return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡…o    |VX000ALMVEI | Autor | Manoel                | Data | 27/07/00 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡…o |  Oferece AlmoxarIfado do Veiculo                             |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/

Function VX000ALMVEI()
//
Local lTesvazio
//
lTesvazio := Empty(M->VVG_CODTES)
If !lVX000Auto // A ROTINA AUTOMATICA NUNCA DEVE REFERENCIAR OBJETOS VISUAIS
	// PARA AS ENTRADAS EXCETO VDI/FROTISTA:
	If cX0OpeMov $ "02345678"
		// SE FOR VEICULO NOVO E TEM PARAMETRO
		If M->VVG_ESTVEI == "0" .and. Trim(GETMV("MV_LOCVEIN")) <> ""
			// ENTAO USA O PARAMETRO DE VEICULO NOVO
			M->VVG_LOCPAD := GETMV("MV_LOCVEIN")
			// SENAO SE FOR USADO E TEM PARAMETRO
		ElseIf  M->VVG_ESTVEI == "1" .and. Trim(GETMV("MV_LOCVEIU")) <> ""
			// ENTAO USA O PARAMETRO DE VEICULO USADO
			M->VVG_LOCPAD := GETMV("MV_LOCVEIU")
		Else
			// SENAO DEIXA O LOCAL PADRAO EM BRANCO
			M->VVG_LOCPAD := "  "
		EndIf
		// PARA VDI/FROTISTA
	ElseIf cX0OpeMov == "1"
		// SE TEM O PARAMETRO
		If !Empty(GETMV("MV_LOCVEIC"))
			// ENTAO USA O PARAMETRO
			M->VVG_LOCPAD := GETMV("MV_LOCVEIC")
		Else
			// DEIXA O LOCAL PADRAO EM BRANCO
			M->VVG_LOCPAD := "  "
		EndIf
	Else
		// DEIXA O LOCAL PADRAO EM BRANCO
		M->VVG_LOCPAD := "  "
	EndIf
	// ATUALIZA O ACOLS E DA REFRESH NA ACOLS
	aCols[n,FG_POSVAR("VVG_LOCPAD")] := M->VVG_LOCPAD
	oGetDados:oBrowse:Refresh(.t.)
EndIf
//
Return .t.

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000FIELDOK| Autor |  Luis Delorme         | Data | 20/12/08 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | FieldOK do aCols - Atualiza os campos com o fiscal.          |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000FIELDOK()
Local aMovVei := {}
// A ROTINA ATUALIZA OS CAMPOS DA INTEGRACAO FISCAL
if ReadVar() == "M->VVG_CHASSI"
	DBSelectArea("VV1")
	DBSetOrder(2)
	DbSeek(xFilial("VV1")+M->VVG_CHASSI)
	If VV1->VV1_ULTMOV == "S"  .and. M->VVG_ESTVEI <> "1"
		If MsgYesNo(STR0096,STR0017)
			M->VVG_ESTVEI := "1"
			aCols[n,FG_POSVAR("VVG_ESTVEI")] := M->VVG_ESTVEI
		Endif
	Endif
	If cUsaGrVA == "1" // Usa Veiculos de forma Agrupada por Modelo no SB1
		DBSelectArea("VV2")
		DBSetOrder(1)
		DbSeek(xFilial("VV2")+VV1->VV1_CODMAR+VV1->VV1_MODVEI)
		DbSelectArea("SB1")
		dbSetOrder(1)
		if !DBSeek(xFilial("SB1")+VV2->VV2_PRODUT)
			MsgStop(STR0095,STR0017) //
			Return(.f.)
		Endif
	Endif
Endif
if ReadVar() == "M->VVG_ESTVEI"
	DBSelectArea("VV1")
	DBSetOrder(2)
	DbSeek(xFilial("VV1")+M->VVG_CHASSI)
	If VV1->VV1_ULTMOV == "S"
		if M->VVG_ESTVEI == "0"
			aMovVei := FGX_VEIMOVS(M->VVG_CHASSI)
			If (aMovVei[1,5] <> "4") .or. (aMovVei[1,5] == "4" .and. VV1->VV1_ESTVEI <> "0") // Não foi uma Devolucao de Compra e o Veículo ja nao era mais NOVO
				//				MsgInfo(STR0094,STR0017)
				//				Return(.f.)
			Endif
		Endif
	Endif
Endif
if ReadVar() == "M->VVG_ITPED"
	if  Empty(M->VVG_ITPED)
		return .t.
	endif
	DBSelectArea("SC7")
	if !DBSeek(xFilial("SC7")+M->VVG_NUMPED+M->VVG_ITPED)
		return .f.
	endif
	if SC7->C7_FORNECE + SC7->C7_LOJA != M->VVF_CODFOR+M->VVF_LOJA
		MsgStop(STR0069+Alltrim(SC7->C7_FORNECE)+"-"+Alltrim(SC7->C7_LOJA)+")",STR0017) // "O fornecedor escolhido é diferente do fornecedor do pedido de compra ("
		return .f.
	endif
	//
	if Empty(M->VVG_CHASSI)
		MsgStop(STR0070,STR0017) // "Preencha o campo CHASSI antes de escolher o item do pedido de compra."
		return .f.
	endif
	DBSelectArea("VV1")
	DBSetOrder(2)
	DbSeek(xFilial("VV1")+M->VVG_CHASSI)
	DBSelectArea("VV2")
	DBSetOrder(1)
	DbSeek(xFilial("VV2")+VV1->VV1_CODMAR+VV1->VV1_MODVEI)
	if VV2->VV2_PRODUT != SC7->C7_PRODUTO
		MsgStop(STR0071,STR0017)   // "O modelo do veículo não corresponde ao modelo do pedido de compra para o item escolhido."
		return .f.
	endif
	M->VVG_VALUNI :=  SC7->C7_PRECO
	MaFisRef("IT_PRCUNI","VVG00",M->VVG_VALUNI)
	MaFisRef("IT_VALMERC","VVG00",M->VVG_VALUNI)
	aCols[n,FG_POSVAR("VVG_VALUNI")] := M->VVG_VALUNI
	M->VVG_VALDES := SC7->C7_DESC1 + SC7->C7_DESC2 + SC7->C7_DESC3
	MaFisRef("IT_DESCONTO","VVG00",M->VVG_VALDES)
	aCols[n,FG_POSVAR("VVG_VALDES")] := M->VVG_VALDES
EndIf
If ReadVar() == "M->VVG_VALUNI" .and. cX0OpeMov == "0"
	DBSelectArea("VAZ")
	DBSetOrder(1)
	DBSeek(xFilial("VAZ") + acols[n,FG_POSVAR("VVG_CHASSI")])
	while xFilial("VAZ") + acols[n,FG_POSVAR("VVG_CHASSI")] == VAZ->VAZ_FILIAL + VAZ->VAZ_CHASSI
		if (VAZ->VAZ_APROVA == "1" .or. VAZ->VAZ_APROVA == "2") .and. M->VVG_VALUNI != VAZ->VAZ_VALCOM .and. VAZ->VAZ_VALCOM > 0
			M->VVG_VALUNI :=  VAZ->VAZ_VALCOM
			MaFisRef("IT_PRCUNI","VVG00",M->VVG_VALUNI)
			MaFisRef("IT_VALMERC","VVG00",M->VVG_VALUNI)
			return .f.
		endif
		DBSkip()
	enddo
endif
If ReadVar() == "M->VVG_CODIND"
	If !Empty(M->VVG_CODIND)
		DBSelectArea("VVH")
		DBSetOrder(1)
		If DbSeek(xFilial("VVH")+M->VVG_CODIND)
			aCols[n,FG_POSVAR("VVG_DIACAR")] := M->VVG_DIACAR := VVH->VVH_DIACAR
		Else
			Return .f.
		EndIf
	EndIf
EndIf

//
If MaFisFound("IT",n) 

	if cX0OpeMov == "5"
		DBSelectArea("SD2")
		DBSetOrder(3)
		if !Empty(VV0->VV0_CLIALI) .and. VV0->VV0_CATVEN=="7"
			DBSeek(xFilial("SD2")+VV0->VV0_NUMNFI+VV0->VV0_SERNFI+VV0->VV0_CLIALI+VV0->VV0_LOJALI+SB1->B1_COD)
		else
			DBSeek(xFilial("SD2")+VV0->VV0_NUMNFI+VV0->VV0_SERNFI+VV0->VV0_CODCLI+VV0->VV0_LOJA+SB1->B1_COD)
		endif
		MaFisAlt("IT_RECORI",SD2->(Recno()),n)	
	Endif
	If ReadVar() == "M->VVG_OPER" .and. !Empty(M->VVG_OPER)
		cTESEnt := MaTesInt(1,M->VVG_OPER,M->VVF_CODFOR,M->VVF_LOJA,iif(cCliForA == "C","C","F"),SB1->B1_COD)
		MaFisRef("IT_TES","VVG00",cTESEnt)
	Endif
	M->VVG_CODTES := MaFisRet(n,"IT_TES")
	aCols[n,FG_POSVAR("VVG_CODTES")] := M->VVG_CODTES
	M->VVG_VALUNI := MaFisRet(n,"IT_VALMERC")
	aCols[n,FG_POSVAR("VVG_VALUNI")] := M->VVG_VALUNI
	MaFisRef("IT_QUANT","VVG00",1)
	MaFisRef("IT_PRCUNI","VVG00",M->VVG_VALUNI)
	//	M->VVG_VALDES := MaFisRet(n,"IT_DESCONTO")
	//	aCols[n,FG_POSVAR("VVG_VALDES")] := M->VVG_VALDES
	M->VVG_TOTSEG := MaFisRet(n,"IT_SEGURO")
	aCols[n,FG_POSVAR("VVG_TOTSEG")] := M->VVG_TOTSEG
	M->VVG_TOTFRE := MaFisRet(n,"IT_FRETE")
	aCols[n,FG_POSVAR("VVG_TOTFRE")] := M->VVG_TOTFRE
	M->VVG_DESACE := MaFisRet(n,"IT_DESPESA")
	aCols[n,FG_POSVAR("VVG_DESACE")] := M->VVG_DESACE
	// CAMPOS LOCALIZADOS BRASIL
	if FG_POSVAR("VVG_VBAIPI") > 0
		M->VVG_VBAIPI := MaFisRet(n,"IT_BASEIPI")
		aCols[n,FG_POSVAR("VVG_VBAIPI")] := M->VVG_VBAIPI
	endif
	If cPaisLoc == "BRA"
		if FG_POSVAR("VVG_ALIIPI") > 0
			M->VVG_ALIIPI := MaFisRet(n,"IT_ALIQIPI")
			acols[n,FG_POSVAR("VVG_ALIIPI")] := M->VVG_ALIIPI
		endif
		if FG_POSVAR("VVG_VALIPI") > 0
			M->VVG_VALIPI := MaFisRet(n,"IT_VALIPI")
			aCols[n,FG_POSVAR("VVG_VALIPI")] := M->VVG_VALIPI
		endif
		if FG_POSVAR("VVG_VBAICM") > 0
			M->VVG_VBAICM := MaFisRet(n,"IT_BASEICM")
			aCols[n,FG_POSVAR("VVG_VBAICM")] := M->VVG_VBAICM
		endif
		if FG_POSVAR("VVG_ALIICM") > 0
			M->VVG_ALIICM := MaFisRet(n,"IT_ALIQICM")
			aCols[n,FG_POSVAR("VVG_ALIICM")] := M->VVG_ALIICM
		endif
		if FG_POSVAR("VVG_ICMCOM") > 0
			M->VVG_ICMCOM := MaFisRet(n,"IT_VALICM")
			aCols[n,FG_POSVAR("VVG_ICMCOM")] := M->VVG_ICMCOM
		endif
		if FG_POSVAR("VVG_VBICRT") > 0
			M->VVG_VBICRT := MaFisRet(n,"IT_BASESOL")
			acols[n,FG_POSVAR("VVG_VBICRT")] := M->VVG_VBICRT
		endif
		if FG_POSVAR("VVG_ICMRET") > 0
			M->VVG_ICMRET := MaFisRet(n,"IT_VALSOL")
			acols[n,FG_POSVAR("VVG_ICMRET")] := M->VVG_ICMRET
		endif
		if FG_POSVAR("VVG_PISENT") > 0
			M->VVG_PISENT := MaFisRet(n,"IT_VALPIS") + MaFisRet(n,"IT_VALPS2")
			aCols[n,FG_POSVAR("VVG_PISENT")] := M->VVG_PISENT
		endif
		if FG_POSVAR("VVG_COFENT") > 0
			M->VVG_COFENT := MaFisRet(n,"IT_VALCOF") + MaFisRet(n,"IT_VALCF2")
			aCols[n,FG_POSVAR("VVG_COFENT")] := M->VVG_COFENT
		endif
	endif
	//
	// ATUALIZA O FOLDER 1 (INFORMACOES DA NF)
	//
	VX000ATUF1()
	// ATUALIZA COMO PAGAR
	VX000ATUCP()
	//
EndIf
//
Return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000LINOK  | Autor |  Manoel               | Data | 14/11/00 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Verifica se a linha da aCols esta coerente                   |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000LINOK()
Local nCntFor
Local aRetPE := {}
// VERIFICA OS CAMPOS OBRIGATORIOS
// O CAMPO VVG_LOCPAD INDICA O ALMOXARIFADO DE ENTRADA DO VEICULO E NAO PODE NUNCA
// ESTAR VAZIO ESSE CAMPO DEVE SER OBRIGATORIO EM UMA PROXIMA ATUALIZACAO DO ATUSX
//
// pula registros deletados
If aCols[n,len(aHeader)+1]
	Return .t.
EndIf

For nCntFor:=1 to Len(aHeader)
	If (X3Obrigat(aHeader[nCntFor,2]) .or. ;
		aHeader[nCntFor,2] == "VVG_LOCPAD") .and. Empty(aCols[n,nCntFor])
		Help("VX000LINOK",1,"OBRIGAT2",,RetTitle(aHeader[nCntFor,2]),4,1)
		Return .f.
	EndIf
Next
// CASO ESTEJA NA ROTINA AUTOMATICA DEVEMOS CHAMAR O FIELDOK
// UMA VEZ PARA INICIALIZAR AS VARIAVEIS FISCAIS
If lVX000Auto
	VX000FIELDOK()
EndIf
//
if GetNewPar("MV_PCOMVEI","0") == "1"
	cStatus := Posicione("VV1",2,xFilial("VV1")+GDFieldGet("VVG_CHASSI",n),"VV1_ESTVEI")
	If cStatus == "0" .And. cX0OpeMov == "0"
		If Empty(GDFieldGet("VVG_NUMPED",n))
			Aviso(STR0017,STR0072,{"Ok"})//"Veiculo novo. Favor informar numero do pedido de compra!"
			return .f.
		EndIf
	EndIf
endif
//
If ExistBlock('PEV000LOK')
	aRetPE := ExecBlock('PEV000LOK')
	if aRetPE[1]
		if !Empty(aRetPE[2])
			M->VVF_FORPRO := "1"
			M->VVF_SERNFI := "R"
			M->VVF_NUMNFI := aRetPE[2]
		endif
		return .t.
	else
		return .f.
	endif
EndIf

Return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000TUDOK  | Autor |  Manoel               | Data | 14/11/00 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o |                                                              |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function VX000TUDOK(nOpc)
Local nCntFor
Local nConta := 0
If nOpc == 4 .or. nOpc == 2 .or. nOpc == 5
	Return .t.
EndIf
// SE DER OK NA JANELA DIRETO DO ACOLS NAO PASSA PELO LINOK. CHAMA-SE A FUNCAO AQUI
If !(VX000LINOK()) .and. !lVX000Auto
	Return .f.
EndIf
// VERIFICA O NRO DE LINHAS DIGITADAS
For nCntFor = 1 to len(aCols)
	If !aCols[nCntFor,len(aCols[nCntFor])]
		nConta++
	EndIf
Next
If nConta == 0
	MsgInfo(STR0043,STR0017) //Nao existe nenhuma linha valida nos itens da nota fiscal. ## atencao
	Return .f.
EndIf
// VERIFICACOES DOS CAMPOS OBRIGATORIOS DA ENCHOICE
For nCntFor:=1 to Len(acpoEncS)
	// pula registros deletados
	If X3Obrigat(acpoEncS[nCntFor]) .and. Empty(&("M->"+acpoEncS[nCntFor]))
		Help(" ",1,"OBRIGAT2",,acpoEncS[nCntFor],4,1)
		Return .f.
	EndIf
Next
//
If M->VVF_FORPRO == "0"
	If Empty(M->VVF_NUMNFI)
		Help(" ",1,"OBRIGAT2",,RetTitle("VVF_NUMNFI"),4,1)
		Return .f.
	EndIf
EndIf
If !MaFisFound('NF')
	// TRANSFORMAR EM HELP
	HELP(" ",1,"NVAZIO",,STR0044,4,1)//Favor preencher os dados da nota fiscal.
	Return .f.
EndIf
// CARREGA AITEPARC
If lVX000Auto
	// Ajusta valor do Frete neste ponto, pois quando se trata de ExecAuto,
	//	o frete estava sendo ZERADO no fiscal...
	If M->VVF_TOTFRE > 0
		MaFisRef("NF_FRETE","VVG00",M->VVF_TOTFRE)
	EndIf
	//
	VX000ATUCP()
Endif
// VERIFICACOES DE COMO PAGAR
nValor := 0
For nCntFor := 1 to Len(aIteParc)
	nValor += aIteParc[nCntFor,2]
Next
If nValor # MaFisRet(,"NF_BASEDUP") .and. !(cX0OpeMov $ "578")
	// TRANSFORMAR EM HELP
	HELP(" ",1,"NVAZIO",,STR0045,4,1)//Valor dos titulos diverge do valor da nota fiscal
	Return .f.
EndIf
// VERIFICA ARMAZENS
For nCntFor = 1 to len(aCols)
	If !aCols[nCntFor,len(aHeader)+1]
		DBSelectArea("SBE")
		If !DBSeek(xFilial("SBE") + aCols[nCntFor,FG_POSVAR("VVG_LOCPAD")])
			If !(MsgYesNo(STR0046+" '"+aCols[nCntFor,FG_POSVAR("VVG_LOCPAD")]+;
				"' "+STR0047+CHR(10)+CHR(13)+;
				STR0048+" '"+;
				Alltrim(aCols[nCntFor,FG_POSVAR("VVG_CHASSI")])+"' ?"))//O armazem # nao existe no sistema # Deseja cria-lo para o chassi
				Return .f.
			EndIf
		EndIf
	EndIf
Next
//
// Ponto de Entrada para validacao
If ( ExistBlock("VX000TOK") )
	lRet := ExecBlock("VX000TOK",.F.,.F.)
	If !lRet
		return .f.
	EndIf
EndIf
Return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Funcao    |VX000TSAIR  | Autor | Andre Luis Almeida    | Data | 25/04/13 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descricao | SAIR DA JANELA PRINCIPAL VEIXX000                            |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function VX000TSAIR(nOpc,cX0OpeMov)
Local lRet := .t.
// Ponto de Entrada para validacao
If ( ExistBlock("VX000SAI") )
	lRet := ExecBlock("VX000SAI",.F.,.F.,{nOpc,cX0OpeMov})
EndIf
Return lRet

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000ALTFIN |Autor  |  Manoel               | Data | 14/11/00 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Permite alteracao das datas dos titulos                      |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000ALTFIN(nCel)
//
Local nOpca := 0
Local nPar1  := nPar2  := nPar3  := 0
Local nSoma1 := nSoma2 := nSoma3 := 0
Local dNovaData := aIteParc[nCel,1]
Local nNovoValor:= aIteParc[nCel,2]
Local valorMax := 0
Local nCntFor
//
//If nCel == Len(aIteParc)
//	Return
//EndIf
//
DBSelectArea("SE4")
DBSetOrder(1)
DBSeek(xFilial("SE4")+M->VVF_FORPAG)
//
For nCntFor :=1 to Len(aIteParc)
	nSoma1 += aIteParc[nCntFor,2]
Next
//
For nCntFor := 1 to nCel - 1
	valorMax += aIteParc[nCntFor,2]
Next
//
valorMax := nSoma1 - valorMax - (Len(aIteParc)-nCel)
//
If Empty(dNovaData) .and. (nNovoValor = 0)
	Return
EndIf

DEFINE MSDIALOG oDlgFin TITLE STR0010 From 18,43 to 25,76 of oMainWnd //Parcelas

@ 010, 025 SAY STR0014 SIZE 40,08 OF oDlgFin PIXEL COLOR CLR_BLUE//data
@ 010, 048 MSGET oNovaData  VAR dNovaData  PICTURE "@D" VALID !EMPTY(dNovaData) ;
SIZE 40,08 OF oDlgFin PIXEL COLOR CLR_HBLUE WHEN (Alltrim(SE4->E4_TIPO)=="A")
@ 021, 025 SAY   STR0007 SIZE 40,08 OF oDlgFin PIXEL COLOR CLR_BLUE //valor
@ 021, 048 MSGET oNovoValor VAR nNovoValor PICTURE "@E 999,999,999.99" ;
VALID (nNovoValor > 0 .AND. nNovoValor<=valorMax )  SIZE 58,08 OF oDlgFin ;
PIXEL COLOR CLR_HBLUE WHEN (nCel # Len(aIteParc).and.Alltrim(SE4->E4_TIPO)=="A")
//

DEFINE SBUTTON FROM 38,60 TYPE 1 ACTION (nOpca := 1,oDlgFin:End()) ENABLE OF oDlgFin
DEFINE SBUTTON FROM 38,95 TYPE 2 ACTION (nOpca := 2,oDlgFin:End()) ENABLE OF oDlgFin
ACTIVATE MSDIALOG oDlgFin CENTER

if nOpca == 1
	aIteParc[nCel,1] := dNovaData
	aIteParc[nCel,2] := nNovoValor
	For nCntFor:=1 to nCel
		nSoma2 := nSoma2 + aIteParc[nCntFor,2]
	Next
	nPar1:= (Len(aIteParc)-nCel)
	nSoma3 := Round( (nSoma1 - nSoma2) / nPar1 ,2)
	nResto := nSoma2
	For nCntFor:=nCel+1 to Len(aIteParc)
		nResto += nSoma3
		aIteParc[nCntFor,2] := nSoma3
	Next
	nResto := nSoma1 - nResto
	If nCel+1 <= Len(aIteParc)
		aIteParc[nCel+1,2] += nResto
	EndIf
	//
	oLbParc:Refresh()
EndIf
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000ATUCP  |Autor  |  Manoel               | Data | 14/11/00 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Atualiza contas a pagar                                      |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000ATUCP()
//
DBSelectArea("SE4")
DBSetOrder(1)
DBSeek(xFilial("SE4")+M->VVF_FORPAG)
//
If lVX000Auto
	If Alltrim(SE4->E4_TIPO) # "A"
		aIteParc := Condicao(MaFisRet(,"NF_BASEDUP"),M->VVF_FORPAG,,M->VVF_DATEMI)
	EndIf
	//
	Return
EndIf
If Alltrim(SE4->E4_TIPO) # "A"
	dDataIni := ctod(" ")
	nDias1P := 0
	nParcel := 0
	nInterv := 0
	aIteParc := Condicao(MaFisRet(,"NF_BASEDUP"),M->VVF_FORPAG,,M->VVF_DATEMI)
	oDatIni:disable()
	oDias1P:disable()
	oParcel:disable()
	oInterv:disable()
Else
	If dDataIni == ctod(" ") .and. nDias1P==0 .and. nParcel==0 .and. nInterv==0
		dDataIni := ddatabase
		oDatIni:enable()
		oDias1P:enable()
		oParcel:enable()
		oInterv:enable()
		nParcel := 1
		If Len(aIteParc)<=1
			VX000CALPAR()
		Endif
	Else
		If Len(aIteParc)<=1
			VX000CALPAR()
		Endif
	EndIf
EndIf
If Empty(aIteParc)
	aIteParc := { { ctod(""),0 } }
EndIf
oLbParc:nAt := 1
oLbParc:SetArray(aIteParc)
oLbParc:bLine := { || { dToc(aIteParc[oLbParc:nAt,1]),;
Transform(aIteParc[oLbParc:nAt,2],"@E 999,999,999.99")}}
oLbParc:refresh()
oDatIni:refresh()
oDias1P:refresh()
oParcel:refresh()
oInterv:refresh()
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000CALPAR |Autor  |  Manoel               | Data | 14/11/00 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Calcula as parcelas do contas a pagar                        |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000CALPAR()
Local nCntFor
Local nValor
nValor := MaFisRet(,"NF_BASEDUP")
if nValor == 0
	return .t.
endif
//
If Empty(M->VVF_FORPAG)
	MsgInfo(STR0049,STR0017) //A forma de pagamento nao foi preenchida. # Atencao
	Return
EndIf
If (nParcel < 1) .or. (dDataIni < ddatabase) .or. (nParcel > nValor)
	MsgInfo(STR0050,STR0017)//Os dados para calculo das percelas nao foram preenchidos corretamente. # Atencao
	Return
EndIf

aIteParc := {}
nValBase := Round(nValor / nParcel ,2)

For nCntFor := 1 to nParcel
	aAdd(aIteParc, {(dDataIni + nDias1P) + ((nCntFor - 1)*nInterv ) , nValBase} )
Next
//
nResto := nValor - (nValBase * nParcel)
//
aIteParc[1,2] += nResto
//
oLbParc:SetArray(aIteParc)
oLbParc:bLine := { || { dToc(aIteParc[oLbParc:nAt,1]),;
Transform(aIteParc[oLbParc:nAt,2],"@E 999,999,999.99")}}
oLbParc:refresh()
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000CANPAR |Autor  |  Manoel               | Data | 14/11/00 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Cancela contas a pagar                                       |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000CANPAR(nTp)
Default nTp := 0
aIteParc := { { ctod(""),0 } }
If nTp == 0
	dDataIni := ctod(" ")
	nDias1P := 0
	nParcel := 0
	nInterv := 0
EndIf
oLbParc:SetArray(aIteParc)
oLbParc:bLine := { || { dToc(aIteParc[oLbParc:nAt,1]),;
Transform(aIteParc[oLbParc:nAt,2],"@E 999,999,999.99")}}
oLbParc:refresh()
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000GRV    |Autor  |  Luis Delorme         | Data | 20/12/08 |##
##+----------+--------------+-------+---------------------+------+----------+##
##|Descri‡„o | Gravacao da nota fiscal de entrada                           |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
0#+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000GRV(nOpc,cX0OpeMov,xSX5NumNota)
Local lRet := .f.
Default xSX5NumNota := {.t.,"",""}
//
lMsErroAuto := .f.
//
If nOpc == 5 .or. nOpc == 4
	//#############################################################################
	//# CANCELAMENTO DA NOTA FISCAL                                               #
	//#############################################################################
	lRet := VX000CANCEL()
	If !lRet
		If lMsErroAuto
			MostraErro()
			Break
		EndIf
		Return .f.
	EndIf
	// Ponto de Entrada Depois do Cancelamento da Nota Fiscal
	If lRet
		If ExistBlock("VX000DCA")
			ExecBlock("VX000DCA",.f.,.f.,{nOpc,cX0OpeMov})
		EndIf
	EndIf
ElseIf nOpc == 3
	//#############################################################################
	//# EMISSAO DA NOTA FISCAL                                                    #
	//#############################################################################
	// SE A ROTINA FISCAL SE PERDEU POR ALGUM MOTIVO O PROCESSO DEVE SER REINICIADO
	If !MaFisFound('NF')
		MsgInfo(STR0069,STR0053+": VX000E01")//Ocorreu um erro inesperado # Favor contactar o administrador do sistema. # Codigo
		Return .f.
	EndIf
	// Ponto de Entrada Antes da Gravacao da Nota Fiscal
	If ExistBlock("VX000ANF")
		ExecBlock("VX000ANF",.f.,.f.,{nOpc,cX0OpeMov})
	EndIf
	//
	lRet := VX000EMINF(nOpc,xSX5NumNota)
	If !lRet
		If lMsErroAuto
			MostraErro()
		EndIf
		Return .f.
	EndIf
	// Ponto de Entrada Depois da Gravacao da Nota Fiscal
	If lRet
		If ExistBlock("VX000DNF")
			ExecBlock("VX000DNF",.f.,.f.,{nOpc,cX0OpeMov})
		EndIf
	EndIf
EndIf
//
If !lVX000Auto
	oDlg:End()
EndIf
Return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000EMINF  | Autor |  Luis Delorme         | Data | 31/07/00 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o |Gravacao e Integracao de Veiculos Normais                     |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000EMINF(nOpc,xSX5NumNota)
Local nCntFor, nCntFor2
Local cClasFis  := ""
Local nL

Local cQuery    := ""
Local cVVAFil   := ""
Local cVVDFil   := ""
Local cQAlAux   := "SQLAUX"
Local cQAlVAZ   := "SQLVAZ"
Local cQAlVS9   := "SQLVS9"
Local cQAlSE1   := "SQLSE1"
Local cMsgVAZ   := ""
Local c9Parcel  := ""
Local c9TipPag  := ""
Local cNumTit   := ""
Local cPrefOri  := GetNewPar("MV_PREFVEI","VEI")
Local nRecNoVS9 := 0
Local nRecNoVAZ := 0
Local lBaixarSE1:= .f.
Local aChassiMov:= {}
Local nCntForDel
Local lTIPMOV   := ( VVF->(FieldPos("VVF_TIPMOV")) > 0 ) // Tipo de Movimento ( Normal / Agregacao / Desagregacao )
Local aFilAtu := FWArrFilAtu()
Local aSM0    := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. )
Local cBkpFilAnt := cFilAnt
Local nCont   := 0
Local cFilVVA := "("
Local lVV1Comp := .t.
Local cFilVV1  := xFilial("VV1")     
Local cSqlVVA := "SQLVVA" 
Local aVV1    := {}  
Local i       := 0
Local lD1_CC := SD1->(FieldPos("D1_CC")) > 0 
Local lVVGCENCUS := VVG->(FieldPos("VVG_CENCUS")) > 0 
Local lD1CONTA := SD1->(FieldPos("D1_CONTA")) > 0 
Local lVVGCONTA := VVG->(FieldPos("VVG_CONTA")) > 0                    
Local lD1ITECT  := SD1->(FieldPos("D1_ITEMCTA")) > 0 
Local lVVGITECT := VVG->(FieldPos("VVG_ITEMCT")) > 0 
Local lD1CLVL   := SD1->(FieldPos("D1_CLVL")) > 0 
Local lVVGCLVL  := VVG->(FieldPos("VVG_CLVL")) > 0 
Local lVVGFCICD := VVG->(FieldPos("VVG_FCICOD")) > 0 
Local lD1FCICOD := SD1->(FieldPos("D1_FCICOD")) > 0 

Private aIteNFE := {}
Private aCabNFE := {}

Default xSX5NumNota := {.t.,"",""}

if cX0OpeMov == "0" // Entrada p/ Compra
	For nCont := 1 to Len(aSM0)
		cFilAnt := aSM0[nCont]
		If lVV1Comp .and. cFilVV1 <> xFilial("VV1") // Verifica se o VV1 nao eh compartilhado
			lVV1Comp := .f.
		EndIf
		cFilVVA += "'"+xFilial("VVA")+"',"
	Next
	cFilAnt := cBkpFilAnt                    
	cFilVVA := left(cFilVVA,len(cFilVVA)-1)+")"
Endif
lReturn := VX000Help(M->VVF_FORPRO,M->VVF_ESPECI)
if !lReturn
	Return(.f.)
Endif

//
// TODAS AS VERIFICACOES JA FORAM REALIZADAS
// AS ROTINAS FISCAIS ESTAO CARREGADAS E DISPONIVEIS
// RESTA AGORA GRAVAR AS TABELAS VVF,VVG,SB1,VV1 e INTEGRAR COM FATURAMENTO
// MATA103 (NFE) e COM FINANCEIRO FINA050
//
For nCntFor := 1 to len(acols)
	n := nCntFor
	// pula registros deletados
	If aCols[nCntFor,len(aHeader)+1]
		loop
	EndIf
	FGX_AMOVVEI(xFilial("VV1"),aCols[nCntFor,FG_POSVAR("VVG_CHASSI")])
next
//#######################
//# Gravacao do VVF     #
//#######################
dbSelectArea("VVF")
lremito := .f.
If !(cPaisLoc == "BRA") .AND. Alltrim(M->VVF_SERNFI) =="R"
	lRemito := .T.
endif

If M->VVF_FORPRO == "1"//Formulario Proprio = Sim
	lRemito:= .f.
	if Alltrim(M->VVF_SERNFI) =="R"
		lRemito := .t.
	elseIf !(cPaisLoc == "BRA")
		nOpcAviso := Aviso(STR0054,STR0055,{STR0056,STR0057}) //Faturamento # Escolha o tipo de documento a ser emitido # Nota Fiscal # Remito
		if nOpcAviso == 1
			lRemito := .f.
		else
			lRemito := .t.
		endif
	endif
	if lRemito
		cSerie := "R  "
		if Empty(M->VVF_NUMNFI)
			cNumero := NxtSX5Nota("R  ", NIL, GetNewPar("MV_TPNRNFS","1"))
		else
			cNumero := M->VVF_NUMNFI
			lMudouNum = .t.
		endif
	else
		If xSX5NumNota[1]
			lRet := SX5NumNota(@cSerie, GetNewPar("MV_TPNRNFS","1"))
		Else
			lRet := .t.
			cNumero := xSX5NumNota[2]
			cSerie  := xSX5NumNota[3]
		EndIf
		If !lRet
			Return .f.
		EndIf
		If GetNewPar("MV_TPNRNFS","1") == "3" // SD9
			cNumero := ""
		Endif
	endif
EndIf
//#############################################################################
//# INICIO DO CONTROLE DE TRANSACAO                                           #
//#############################################################################
BEGIN TRANSACTION

// QUANDO FOR FORMULARIO PROPRIO IGUAL A SIM E O PARAMETRO MV_TPNRNFS FOR IGUAL A 3 -> EMISSAO DE NOTAS PELO SD9
// O CONTEUDO DA VARIVEL cNumero PODE SER ALTERADO NO MOMENTO DA CHAMADA DO MATA103

dbSelectArea("VVF")
M->VVF_TRACPA := GetSxENum("VVF","VVF_TRACPA")
ConfirmSx8()

If M->VVF_FORPRO == "1" //Formulario Proprio = Sim
	If !(lMudouNum) .and. lRemito
		cNumero := NxtSX5Nota(cSerie, NIL, GetNewPar("MV_TPNRNFS","1"))
	EndIf
	M->VVF_NUMNFI := cNumero
	M->VVF_SERNFI := cSerie
Else
	cNumero := M->VVF_NUMNFI
	cSerie := M->VVF_SERNFI
EndIf
//
dbSelectArea("VVF")
dbSetOrder(6)
// SE FOI ENCONTRADA NF PARA ESSA TRANSACAO HOUVE UM ERRO
If VVF->(dbSeek(xFilial("VVF")+cNumero+cSerie + M->VVF_CODFOR + M->VVF_LOJA))
	If VVF->VVF_SITNFI # "0"
		MsgInfo(STR0058,STR0017) //Ja existe nota fiscal com a numeracao escolhida. # atencao
		DisarmTransaction()
		lMSErroAuto := .t.
		Return .f.
	EndIf
EndIf
// CALCULA O NUMERO DE VEICULOS DIGITADOS
For nCntFor = 1 to len(aCols)
	If !aCols[nCntFor,len(aCols[nCntFor])]
		M->VVF_QTDVEI := M->VVF_QTDVEI + 1
	EndIf
Next
// MONTA OS CAMPOS DO VVF DEPENDENTES DE FISCAL
DBSelectArea("SX3")
DBSetOrder(1)
DBSeek("VVF")
while SX3->X3_ARQUIVO=="VVF"
	cValid	:= AllTrim(UPPER(SX3->X3_VALID))
	If "MAFISREF"$cValid
		nPosRef := AT('MAFISREF("',cValid) + 10
		if AT('","VX000",',cValid) > 0
			cRefCols:=Substr(cValid,nPosRef,AT('","VX000",',cValid)-nPosRef )
			&("M->"+X3_CAMPO):= MaFisRet(,cRefCols)
		endif
	EndIf
	DbSkip()
enddo
// DA RECLOCK NA TABELA PARA INCLUIR REGISTRO
If !RecLock("VVF",.t.)
	Help("  ",1,"REGNLOCK")
	DisarmTransaction()
	RollBackSX8()
	Return .f.
EndIf

M->VVF_ALIICM := 0

// GRAVA TODOS OS CAMPOS QUE ESTAO NA MEMORIA
FG_GRAVAR("VVF")
//
VVF->VVF_FILIAL := xFilial("VVF")
VVF->VVF_SITNFI := "1" && Valida
VVF->VVF_QTDVEI := M->VVF_QTDVEI
VVF->VVF_DTHEMI := left(Dtoc(dDataBase),6) + right(Dtoc(dDataBase),2) + "/" + Time() // Dia/Mes/Ano(2 posicoes)/Hora:Minuto:Segundo
VVF->VVF_OPEMOV := cX0OpeMov
If lTIPMOV
	VVF->VVF_TIPMOV := "0" // 0 = Normal
EndIf
//
MSMM(VVF->VVF_OBSMEM,TamSx3("VVF_OBSERV")[1],,&(aMemos[1][2]),1,,,"VVF","VVF_OBSMEM")
MSMM(VVF->VVF_OBSMNF,TamSx3("VVF_OBSENF")[1],,&(aMemos2[1][2]),1,,,"VVF","VVF_OBSMNF")
MsUnlock()
//#############################
//# Fim da Gravacao do VVF    #
//#############################
nRecVVF := Recno()
nSlv := n			// Salva a variavel n do acols

nCntForDel := 0
For nCntFor = 1 to len(acols)
	// JANELA DE ABORTO
	If VX000ABORT()
		DisarmTransaction()
		RollBackSX8()
		Return .f.
	EndIf
	n = nCntFor
	// pula registros deletados
	If aCols[nCntFor,len(aHeader)+1]
		loop
	EndIf
	nCntForDel ++
	//################################################
	//# Calculo do Custo do Veiculo                  #
	//################################################
	DBSelectArea("VV1")
	DBSetOrder(2)
	DBSeek(xFilial("VV1")+aCols[nCntFor,FG_POSVAR("VVG_CHASSI")])

	if cX0OpeMov == "0" // Entrada p/ Compra
		aAdd(aVV1,{VV1->(Recno())})
	Endif	

	DBSelectArea("VV2")
	DBSetOrder(1)
	DbSeek(xFilial("VV2")+VV1->VV1_CODMAR+VV1->VV1_MODVEI)
	DBSelectArea("VVH")
	DBSetOrder(1)
	DbSeek(xFilial("VVH")+VVG->VVG_CODIND)
	DBSelectArea("VVG")
	FG_MEMVAR()
	
	nCustoVeiculo := 0
	If M->VVG_ESTVEI == "0" //Novo
		If !Empty(VV2->VV2_FORCUS)       //Modelo do Veiculo
			nCustoVeiculo := FGX_FORMULA(VV2->VV2_FORCUS)
		ElseIf !Empty(VE4->VE4_FORCTB)   //Parametros da Montadora do Custo Contabil
			nCustoVeiculo := FGX_FORMULA(VE4->VE4_FORCTB)
		EndIf
	Else // Usado
		cFor := GetMv("MV_VUCCTB")
		If !Empty(cFor)
			nCustoVeiculo := FG_FORMULA(cFor)
		EndIf
	EndIf
	If nCustoVeiculo <= 0
		If MaFisFound('NF')
			nCustoVeiculo := MaFisRet(nCntFor,"IT_TOTAL")
		Else
			nCustoVeiculo := M->VVG_VALUNI
		EndIf
	EndIf
	
	lGrCodInd := .f.
	if cX0OpeMov $ "24578" // Remessa / Consignado / Devolução / Ret Remessa / Ret Consig
		aMovsRem := FGX_VEIMOVS( aCols[nCntFor,FG_POSVAR("VVG_CHASSI")] , "S")
		if Len(aMovsRem) > 0
			DBSelectArea("VVA")
			DBSetOrder(1)
			DBSeek(aMovsRem[1,2]+aMovsRem[1,3]+aCols[nCntFor,FG_POSVAR("VVG_CHASSI")])
			nCustoVeiculo := VVA->VVA_VCAVEI
			cCodIndRem :=  VVA->VVA_CODIND
			lGrCodInd := .t.
		endif
	Elseif cX0OpeMov == "3" // Tranferencia
		aMovsTrf := FGX_VEIMOVS( aCols[nCntFor,FG_POSVAR("VVG_CHASSI")] , "S")
		if Len(aMovsTrf) > 0
			DBSelectArea("VVA")
			DBSetOrder(1)
			DBSeek(aMovsTrf[1,2]+aMovsTrf[1,3]+aCols[nCntFor,FG_POSVAR("VVG_CHASSI")])
			cCodIndRem :=  VVA->VVA_CODIND
			lGrCodInd := .t.
		endif
	endif
	//################################################################
	//# Gravacao do VVG                                              #
	//################################################################
	DBSelectArea("VV1")
	DBSetOrder(2)
	If !(DBSeek(xFilial("VV1")+aCols[nCntFor,FG_POSVAR("VVG_CHASSI")]))
		DisarmTransaction()
		RollBackSX8()
		MsgInfo(STR0070,STR0053+": VX000E03")//Ocorreu um erro inesperado # Favor contactar o administrador do sistema # Codigo
		Return .f.
	EndIf
	dbSelectArea("VVG")
	RecLock("VVG",.t.)
	FG_GRAVAR("VVG",aCols,aHeader,nCntFor)
	VVG->VVG_FILIAL := xFilial("VVG")
	VVG->VVG_TRACPA := VVF->VVF_TRACPA
	VVG->VVG_CHAINT := VV1->VV1_CHAINT
	if !cX0OpeMov $ "03" // Compra e Transferencia
		VVG->VVG_VCNVEI := nCustoVeiculo
	Endif
	if lGrCodInd
		VVG->VVG_CODIND := cCodIndRem
	endif
	MsUnlock()
	lLivreDebito := .f.
	if cX0OpeMov == "0" // compra
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica baixa do veículo dado como entrada em atendimentos  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If VS9->(FieldPos("VS9_PARCEL"))>0
			
			If VV1->VV1_CHASSI == aCols[nCntFor,FG_POSVAR("VVG_CHASSI")]
				cMsgVAZ := ""
				lBaixarSE1 := .f.
				////////////////////////////////////////////////////
				// Utilizar somente a ultima AVALIACAO do Veiculo //
				////////////////////////////////////////////////////
				cQuery := "SELECT VAZ.R_E_C_N_O_ VAZRECNO , VAZ.VAZ_CODIGO , VAZ.VAZ_TIPAVA , VAZ.VAZ_APROVA FROM "+RetSqlName("VAZ")+" VAZ WHERE "
				cQuery += "VAZ.VAZ_FILIAL='"+xFilial("VAZ")+"' AND VAZ.VAZ_CHASSI='"+VV1->VV1_CHASSI+"' AND VAZ.D_E_L_E_T_=' '"
				cQuery += "ORDER BY VAZ.VAZ_REVISA DESC"
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVAZ, .F., .T. )
				If !( cQAlVAZ )->( Eof() )
					If ( cQAlVAZ )->( VAZ_APROVA ) == "0" // Avaliacao nao Aprovada
						cMsgVAZ := STR0073+VV1->VV1_CHASSI+". "+ STR0074// "Existe avaliação não aprovada para o chassi " "Impossivel continuar."
					Else
						If ( cQAlVAZ )->( VAZ_TIPAVA ) == "1" // Troca
							///////////////////////////
							// Verificar Atendimento //
							///////////////////////////
							cQuery := "SELECT VV9.VV9_STATUS , VV9.VV9_NUMATE , VV0.VV0_NUMNFI , VS9.R_E_C_N_O_ VS9RECNO , VS9.VS9_PARCEL , VS9.VS9_DATBAI , VS9.VS9_TIPPAG FROM "+RetSqlName("VS9")+" VS9 "
							cQuery += "INNER JOIN "+RetSQLName("VV0")+" VV0 ON 	( VV0.VV0_FILIAL='"+xFilial("VV0")+"' AND VV0.VV0_NUMTRA=VS9.VS9_NUMIDE AND VV0.D_E_L_E_T_=' ' ) "
							cQuery += "INNER JOIN "+RetSQLName("VV9")+" VV9 ON 	( VV9.VV9_FILIAL=VV0.VV0_FILIAL AND VV9.VV9_NUMATE=VV0.VV0_NUMTRA AND VV9.D_E_L_E_T_=' ' ) "
							cQuery += "WHERE VS9.VS9_FILIAL='"+xFilial("VS9")+"' AND VS9.VS9_TIPOPE='V' AND VS9.VS9_REFPAG='"+( cQAlVAZ )->( VAZ_CODIGO )+"' AND VS9.D_E_L_E_T_=' '"
							dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVS9, .F., .T. )
							If !( cQAlVS9 )->( Eof() )
								////////////////////////////////////////////////////////////////
								// Verificar se o Atendimento esta 'Aprovado' ou 'Finalizado' //
								////////////////////////////////////////////////////////////////
								If !( ( cQAlVS9 )->( VV9_STATUS ) $ "L/F" ) .and. GetNewPar("MV_BLQVEIU","S") == "S"
									cMsgVAZ := STR0075+( cQAlVS9 )->( VV9_NUMATE )+STR0076+VV1->VV1_CHASSI+"."+STR0074
								Else
									
									/////////////////////////////////////////////////////////////////////
									// Baixar automaticamente o Titulo correspondente ao Veiculo Usado //
									/////////////////////////////////////////////////////////////////////
									If Empty(( cQAlVS9 )->( VS9_DATBAI )) .and. GetNewPar("MV_BCRVEIU","S") == "S"
										cNumTit := "V"+Right(( cQAlVS9 )->( VV9_NUMATE ),TamSx3("E1_NUM")[1]-1)
										If GetNewPar("MV_TITATEN","0") == "0" // Gera Titulo na Finalizacao
											If !Empty(( cQAlVS9 )->( VV0_NUMNFI ))
												cNumTit := ( cQAlVS9 )->( VV0_NUMNFI )
											EndIf
										EndIf
										c9Parcel   := ( cQAlVS9 )->( VS9_PARCEL )
										c9TipPag   := ( cQAlVS9 )->( VS9_TIPPAG )
										lBaixarSE1 := .t.
									EndIf
								EndIf
							Else
								cMsgVAZ := STR0077+VV1->VV1_CHASSI+STR0074
							EndIf
							nRecNoVS9  := ( cQAlVS9 )->( VS9RECNO )
							nRecNoVAZ  := ( cQAlVAZ )->( VAZRECNO )
							( cQAlVS9 )->( dbCloseArea() )
						EndIf
					EndIf
				EndIf
				( cQAlVAZ )->( dbCloseArea() )
				DbSelectArea("VAZ")
				If !Empty(cMsgVAZ)
					MsgStop(cMsgVAZ,STR0017)
					DisarmTransaction()
					RollBackSX8()
					return .f.
				EndIf
				If lBaixarSE1
					//
					DBSelectArea("SF4")
					DBSetOrder(1)
					DBSeek(xFilial("SF4")+aCols[nCntFor,FG_POSVAR("VVG_CODTES")])
					if Alltrim(SF4->F4_DUPLIC) == "S"
						MsgStop(STR0078,STR0017) // "Para compra de veiculos envolvidos em troca utilize um T.E.S. que não gere titulos. Impossivel continuar."
						DisarmTransaction()
						RollBackSX8()
						return .f.
					Endif
					//
					lLivreDebito := .t.
					//
					///////////////////////////////////////////////////////////////////
					// Baixar Titulo no SE1 - Titulo correspondente ao Veiculo Usado //
					///////////////////////////////////////////////////////////////////
					cQuery := "SELECT SE1.R_E_C_N_O_ AS RECSE1 FROM " + RetSQLName("SE1") + " SE1 WHERE SE1.E1_FILIAL='" + xFilial("SE1") + "' AND SE1.E1_NUM='"+cNumTit+"' AND SE1.E1_PREFORI='"+cPrefOri+"' AND "
					cQuery += "SE1.E1_PARCELA='"+Alltrim(c9Parcel)+"' AND SE1.E1_TIPO='"+Alltrim(c9TipPag)+"' AND SE1.D_E_L_E_T_=' '"
					dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlSE1, .F., .T. )
					While !( cQAlSE1 )->(Eof())
						DbSelectArea("SE1")
						DbGoTo(( cQAlSE1 )->RECSE1)
						aBaixa  := {{"E1_PREFIXO" ,E1_PREFIXO         ,Nil } ,;
						{"E1_NUM"	   ,E1_NUM             ,Nil } ,;
						{"E1_PARCELA"  ,E1_PARCELA         ,Nil } ,;
						{"E1_TIPO"	   ,E1_TIPO            ,Nil } ,;
						{"AUTMOTBX"	   ,"NOR"              ,Nil } ,;
						{"AUTDTBAIXA"  ,dDataBase          ,Nil } ,;
						{"AUTDTCREDITO",dDataBase          ,Nil } ,;
						{"AUTHIST"	  ,"BAIXA VEIC USADO"  ,Nil } ,;
						{"AUTVALREC"   ,SE1->E1_VALOR      ,Nil }}
						MSExecAuto({|x| FINA070(x)},aBaixa)
						If lMsErroAuto
							( cQAlSE1 )->( dbCloseArea() )
							DbSelectArea("SE1")
							DisarmTransaction()
							RollBackSX8()
							MostraErro()
							Return .f.
						EndIf
						( cQAlSE1 )->(dbSkip())
					EndDo
					( cQAlSE1 )->( dbCloseArea() )
					//////////////////////////
					// Atualiza arquivo VS9 //
					//////////////////////////
					DbSelectArea("VS9")
					DbGoto(nRecNoVS9)
					RecLock("VS9",.f.)
					VS9->VS9_DATBAI := ddatabase
					MsUnLock()
					//
				endif
				If nRecNoVAZ <> 0
					//////////////////////////
					// Atualiza arquivo VAZ //
					//////////////////////////
					DbSelectArea("VAZ")
					DbGoto(nRecNoVAZ)
					RecLock("VAZ",.f.)
					VAZ->VAZ_TRACPA := VVF->VVF_TRACPA
					VAZ->VAZ_FILENT := VVF->VVF_FILIAL
					MsUnLock()
					//
				EndIf
				DbSelectArea("SE1")
			endif
		endif
	EndIf
	//
	// Monta e verifica localização
	//
	cLocaliz := left(GetNewPar("MV_RECVEIC","RECEPCAO VEIC")+space(TamSX3("D3_LOCALIZ")[1]),TamSX3("D3_LOCALIZ")[1])
	if GetNewPar("MV_LOCVZL","N")=="S" .and. !Empty(VVG->VVG_LOCPAD) .and. !Empty(VVG->VVG_LOCALIZ)  // USA LOCALIZACAO DE VEICULOS
		cLocaliz := VVG->VVG_LOCALIZ
		DBSelectArea("VZL")
		DBSetOrder(1)
		if DBSeek(xFilial("VZL")+VVG->VVG_LOCPAD+VVG->VVG_LOCALIZ)
			if VZL->VZL_QTDATU < VZL->VZL_QTDMAX
				reclock("VZL",.f.)
				VZL->VZL_QTDATU := VZL->VZL_QTDATU + 1
				msunlock()
			else
				DisarmTransaction()
				RollBackSX8()
				MsgInfo(STR0079+Alltrim(VVG->VVG_LOCPAD)+"/"+Alltrim(VVG->VVG_LOCALIZ)+STR0080,STR0017)
				return .f.
			endif
		endif
	endif
	//
	SF4->(DbSetOrder(1))
	SF4->(dbSeek(xFilial("SF4")+VVG->VVG_CODTES))
	//################################################################
	//# Gravacao do VV1                                              #
	//################################################################
	If cX0OpeMov $ "0135" // COMPRAS, TRANSFERENCIA e DEVOLUCAO
		// Le SA1 e posiciona no codigo da propria concessionaria
		// O SA1 ficara, entao, posicionado no cliente que
		// representa a propria concessionaria
		DBSelectArea("SA1")
		dbSetOrder(3)
		lAchouSA1 := .F.
		aSM0 := FWArrFilAtu(cEmpAnt,cFilAnt) // Filial Origem (Filial logada)
		cTexto = aSM0[18]
		nAt = At("-",cTexto)
		while nAt != 0
			cTexto := Subs(cTexto,1,nAt-1) + Subs(cTexto,nAt+1)
			nAt = At("-",cTexto)
		enddo
		If dbSeek(xFilial("SA1")+cTexto)
			lAchouSA1 := .t.
		EndIf
		If !lAchouSA1
			MsgInfo(STR0081+" ["+aSM0[18]+"] "+STR0082+;
			" "+STR0083)//A empresa com CNPJ nro ## nao esta cadastrada ## corretamente no cadastro de clientes. CNPJ nao encontrado
			DisarmTransaction()
			RollBackSX8()
			Return .f.
		EndIf
	ElseIf cX0OpeMov $ "24" // REMESSA e CONSIGNADO
		// NESSE CASO O CLIENTE JA ESTA POSICIONADO NO PREENCHIMENTO DA NF.
		// ELE EH O PROPRIETARIO DO VEICULO
		DBSelectArea("SA1")
		dbSetOrder(1)
		DBSeek(xFilial("SA1")+M->VVF_CODFOR+M->VVF_LOJA)
		lAchouSA1 := .t.
	EndIf
	//
	reclock("VV1",.f.)
	If cX0OpeMov $ "0135" // COMPRAS, TRANSFERENC e DEVOLUCAO
		VV1->VV1_PROATU := SA1->A1_COD
		VV1->VV1_LJPATU := SA1->A1_LOJA
		VV1->VV1_DOCIND := SA1->A1_CGC
		VV1->VV1_ESTVEI := VVG->VVG_ESTVEI
	EndIf
	If VV1->VV1_SITVEI == "1" .and. cX0OpeMov $ "05" // VEICULO JA VENDIDO E ESTA REALIZANDO UMA ENTRADA POR COMPRA OU POR DEVOLUCAO
		VV1->VV1_RESERV = "0"
		VV1->VV1_HORRES := stod("00000000")
		VV1->VV1_HORVEN := stod("00000000")
	EndIf
	VV1->VV1_LOCPAD := VVG->VVG_LOCPAD
	MsUnlock()
	
	//#############################################################################
	//# Gravacao do SB1                                                           #
	//#############################################################################
	
	cCodSB1 := Left(GetMv("MV_GRUVEI")+Space(10),Len(SB1->B1_GRUPO))+"_"+VVG->VVG_CHAINT
	
	dbSelectArea("SB1")
	dbSetOrder(7)
	if !dbSeek(xFilial("SB1")+cGruVei+VV1->VV1_CHAINT)
		aIncSB1 := {}
		aAdd(aIncSB1,{"B1_FILIAL"  ,xFilial("SB1")    ,Nil})
		aAdd(aIncSB1,{"B1_COD"     ,cCodSB1				 ,Nil})
		aAdd(aIncSB1,{"B1_CODITE"  ,VV1->VV1_CHAINT   ,Nil})
		aAdd(aIncSB1,{"B1_DESC"    ,VV1->VV1_CHASSI   ,Nil})
		aAdd(aIncSB1,{"B1_TIPO"    ,GetMv("MV_TIPVEI"),Nil})
		aAdd(aIncSB1,{"B1_UM"      ,"UN"              ,Nil}) // <-- ESTA ENGESSADO ESSE CODIGO AQUI
		aAdd(aIncSB1,{"B1_LOCPAD"  ,VVG->VVG_LOCPAD   ,Nil}) // VVG->VVG_LOCPAD
		aAdd(aIncSB1,{"B1_PICM"    ,0	              	 ,Nil}) // nPICM
		aAdd(aIncSB1,{"B1_IPI"     ,VVG->VVG_ALIIPI   ,Nil}) // VVG->VVG_ALIIPI
		aAdd(aIncSB1,{"B1_TE"      ,VVG->VVG_CODTES   ,Nil}) //
		aAdd(aIncSB1,{"B1_PRV1"    ,VV1->VV1_SUGVDA   ,Nil}) //
        
		If VV1->(FieldPos("VV1_CONTA")) > 0
			aAdd(aIncSB1,{"B1_CONTA"   ,VV1->VV1_CONTA    ,Nil})
			aAdd(aIncSB1,{"B1_CC"      ,VV1->VV1_CC       ,Nil})
			aAdd(aIncSB1,{"B1_ITEMCC"  ,VV1->VV1_ITEMCC   ,Nil})
			aAdd(aIncSB1,{"B1_CLVL"    ,VV1->VV1_CLVL     ,Nil})
		Else
			aAdd(aIncSB1,{"B1_CONTA"   ,VVG->VVG_CONTA    ,Nil}) // VVG->VVG_CONTA
			aAdd(aIncSB1,{"B1_CC"      ,VVG->VVG_CENCUS   ,Nil}) // VVG->VVG_CENCUS
			aAdd(aIncSB1,{"B1_ITEMCC"  ,VVG->VVG_ITEMCT   ,Nil})
			aAdd(aIncSB1,{"B1_CLVL"    ,VVG->VVG_CLVL     ,Nil})
		EndIf
		aAdd(aIncSB1,{"B1_PESO"    ,1                 ,Nil})
		aAdd(aIncSB1,{"B1_TIPOCQ"  ,"M"               ,Nil})
		aAdd(aIncSB1,{"B1_FABRIC"  ,""                ,Nil}) // cNomFab
		aAdd(aIncSB1,{"B1_CONTRAT" ,"N"               ,Nil})
		aAdd(aIncSB1,{"B1_LOCALIZ" ,"N"               ,Nil})
		aAdd(aIncSB1,{"B1_CODBAR"  ,VV1->VV1_CHAINT   ,Nil})
		aAdd(aIncSB1,{"B1_ORIGEM"  ,VVG->VVG_SITTRI   ,Nil}) // VVG->VVG_SITTRI
		aAdd(aIncSB1,{"B1_IRRF"    ,"N"               ,Nil})
		aAdd(aIncSB1,{"B1_CONTSOC" ,"N"               ,Nil})
		aAdd(aIncSB1,{"B1_MRP"     ,"N"               ,Nil})
		aAdd(aIncSB1,{"B1_GRUPO"   ,GetMv("MV_GRUVEI"),Nil})
		aAdd(aIncSB1,{"B1_POSIPI"  ,VV1->VV1_POSIPI  ,Nil})
		aAdd(aIncSB1,{"B1_GRTRIB"  ,VV1->VV1_GRTRIB   ,Nil})
		If SB1->(FieldPos("B1_CHASSI"))>0
			aAdd(aIncSB1,{"B1_CHASSI"    ,VV1->VV1_CHASSI   ,Nil})
		Endif
		if GetNewPar("MV_MARGSOL",0) > 0
			aAdd(aIncSB1,{"B1_PICMENT"  ,GetNewPar("MV_MARGSOL",0) ,Nil})
		Endif
		If VV1->(FieldPos("VV1_CEST"))>0 .and. SB1->(FieldPos("B1_CEST"))>0
			aAdd(aIncSB1,{"B1_CEST"  ,VV1->VV1_CEST   ,Nil})
		Endif
		lMsErroAuto := .f.
		//
		//Ponto de Entrada p/ Atualizar o Cadastro de Produto
		If ExistBlock("VA010AB1")
			aIncSB1 := ExecBlock("VA010AB1",.f.,.f.,{aIncSB1})
		EndIf
		dbSelectArea("SB1")
		dbSetOrder(1)
		MSExecAuto({|x,y| mata010(x)},aIncSB1,3)
		//
		if lMsErroAuto
			DisarmTransaction()
			RollBackSX8()
			MostraErro()
			return .f.
		Endif
	endif
	dbSelectArea("SB1")
	dbSetOrder(7)
	if dbSeek(xFilial("SB1")+cGruVei+VV1->VV1_CHAINT)
	
		RecLock("SB1",.f.)
		SB1->B1_LOCPAD := VVG->VVG_LOCPAD
		SB1->B1_TE     := VVG->VVG_CODTES
		SB1->B1_PRV1   := VV1->VV1_SUGVDA
		If VV1->(FieldPos("VV1_CONTA")) > 0
			If !Empty(VV1->VV1_CONTA)
				SB1->B1_CONTA  := VV1->VV1_CONTA
			EndIf
			If !Empty(VV1->VV1_CC)
				SB1->B1_CC     := VV1->VV1_CC
			EndIf
			If !Empty(VV1->VV1_ITEMCC)
				SB1->B1_ITEMCC := VV1->VV1_ITEMCC
			EndIf
			If !Empty(VV1->VV1_CLVL)
				SB1->B1_CLVL   := VV1->VV1_CLVL
			EndIf
		Else
			If !Empty(VVG->VVG_CONTA)
				SB1->B1_CONTA  := VVG->VVG_CONTA
			EndIf
			If !Empty(VVG->VVG_CENCUS)
				SB1->B1_CC     := VVG->VVG_CENCUS
			EndIf
			If !Empty(VVG->VVG_ITEMCT)
				SB1->B1_ITEMCC := VVG->VVG_ITEMCT
			EndIf
			If !Empty(VVG->VVG_CLVL)
				SB1->B1_CLVL   := VVG->VVG_CLVL
			EndIf
		EndIf

		If !Empty(VV1->VV1_GRTRIB)
			SB1->B1_GRTRIB := VV1->VV1_GRTRIB
		EndIf
		
		If !Empty(VVG->VVG_SITTRI)
			SB1->B1_ORIGEM := VVG->VVG_SITTRI
		Endif
		if cX0OpeMov == "0" // Compra
			SB1->B1_UPRC   := nCustoVeiculo
		Endif
		MsUnlock()
		
	Else
		MsgInfo(STR0070,STR0053+" - SB1")//Ocorreu um erro inesperado # Favor contactar o administrador do sistema # Codigo
		DisarmTransaction()
		RollBackSX8()
		MostraErro()
		return .f.
	Endif
	//
	dbSelectArea("SB1")
	dbSetOrder(1)
	If cUsaGrVA == "1" // Usa Veiculos de forma Agrupada por Modelo no SB1
		DBSelectArea("VV2")
		DBSetOrder(1)
		DbSeek(xFilial("VV2")+VV1->VV1_CODMAR+VV1->VV1_MODVEI)
		DbSelectArea("SB1")
		DbSetOrder(1)
		DBSeek(xFilial("SB1")+VV2->VV2_PRODUT)
	Endif
	//
	if cX0OpeMov == "5"
		DBSelectArea("SD2")
		DBSetOrder(3)
		if !Empty(VV0->VV0_CLIALI) .and. VV0->VV0_CATVEN=="7"
			DBSeek(xFilial("SD2")+VV0->VV0_NUMNFI+VV0->VV0_SERNFI+VV0->VV0_CLIALI+VV0->VV0_LOJALI+SB1->B1_COD)
		else
			DBSeek(xFilial("SD2")+VV0->VV0_NUMNFI+VV0->VV0_SERNFI+VV0->VV0_CODCLI+VV0->VV0_LOJA+SB1->B1_COD)
		endif
		MaFisAlt("IT_RECORI",SD2->(Recno()),nCntFor)
	Endif
	//
	cClasFis := VVG->VVG_SITTRI
	If Empty(Right(VVG->VVG_SITTRI,2))
		cClasFis := SB1->B1_ORIGEM+SF4->F4_SITTRIB
	Endif
	//
	aTemp := {}
	
	aAdd(aTemp,{"D1_DOC"     ,VVF->VVF_NUMNFI							,Nil})
	aAdd(aTemp,{"D1_SERIE"   ,VVF->VVF_SERNFI							,Nil})
	aAdd(aTemp,{"D1_ITEM"    ,strzero(nCntForDel,TamSX3("D1_ITEM")[1])	,Nil})
	aAdd(aTemp,{"D1_COD"     ,SB1->B1_COD             					,Nil})
	aAdd(aTemp,{"D1_UM"      ,SB1->B1_UM             					,Nil})
	aAdd(aTemp,{"D1_QUANT"   ,1											,Nil})
	aAdd(aTemp,{"D1_VUNIT"   ,MaFisRet(nCntFor,"IT_VALMERC")			,Nil})
	aAdd(aTemp,{"D1_TOTAL"   ,MaFisRet(nCntFor,"IT_VALMERC")			,Nil})
	aAdd(aTemp,{"D1_EMISSAO" ,VVF->VVF_DATEMI							,Nil})
	aAdd(aTemp,{"D1_TES"     ,MaFisRet(nCntFor,"IT_TES")				,Nil})
	aAdd(aTemp,{"D1_VALFRE"  ,MaFisRet(nCntFor,"IT_FRETE")				,Nil})
	aAdd(aTemp,{"D1_PESO"    ,SB1->B1_PESO								,Nil})
	aAdd(aTemp,{"D1_RATEIO"  ,'2'                      					,Nil})
	aAdd(aTemp,{"D1_VALIPI"  ,MaFisRet(nCntFor,"IT_VALIPI")				,Nil})
	aAdd(aTemp,{"D1_IPI"     ,MaFisRet(nCntFor,"IT_ALIQIPI")			,Nil})
	aAdd(aTemp,{"D1_BASEIPI" ,MaFisRet(nCntFor,"IT_BASEIPI")			,Nil})
	aAdd(aTemp,{"D1_PICM"    ,MaFisRet(nCntFor,"IT_ALIQICM")			,Nil})
	aAdd(aTemp,{"D1_VALICM"  ,MaFisRet(nCntFor,"IT_VALICM")				,Nil})
	aAdd(aTemp,{"D1_BRICMS"  ,MaFisRet(nCntFor,"IT_BASESOL")			,Nil})
	aAdd(aTemp,{"D1_ICMSRET" ,MaFisRet(nCntFor,"IT_VALSOL") 			,Nil})
	aAdd(aTemp,{"D1_BASEICM" ,MaFisRet(nCntFor,"IT_BASEICM")			,Nil})
	aAdd(aTemp,{"D1_VALICM"  ,MaFisRet(nCntFor,"IT_VALICM")				,Nil})
	aAdd(aTemp,{"D1_VALDESC" ,MaFisRet(nCntFor,"IT_DESCONTO")			,Nil})
	aAdd(aTemp,{"D1_LOCAL"   ,VVG->VVG_LOCPAD          					,Nil})
	if !cX0OpeMov $ "03" // Compra e Transferencia
		aAdd(aTemp,{"D1_CUSTO"   ,nCustoVeiculo            				,Nil})
	Endif
	aAdd(aTemp,{"D1_CLASFIS" ,cClasFis	            					,Nil})
	aAdd(aTemp,{"D1_CHASSI" ,VV1->VV1_CHASSI           					,Nil})
	aAdd(aTemp,{"D1_PLACA"  ,VV1->VV1_PLAVEI           					,Nil})

	aAdd(aTemp,{"D1_CF"		 ,MaFisRet(nCntFor,"IT_CF")		        	,Nil})

	if lD1_CC .and. lVVGCENCUS .and. !Empty(VVG->VVG_CENCUS)
		aAdd(aTemp,{"D1_CC"  ,VVG->VVG_CENCUS          					,Nil})
	Endif
	if lD1CONTA .and. lVVGCONTA .and. !Empty(VVG->VVG_CONTA)
		aAdd(aTemp,{"D1_CONTA"  ,VVG->VVG_CONTA        					,Nil})
	Endif
	if lD1ITECT .and. lVVGITECT .and. !Empty(VVG->VVG_ITEMCT)
		aAdd(aTemp,{"D1_ITEMCTA"  ,VVG->VVG_ITEMCT     					,Nil})
	Endif
	if lD1CLVL .and. lVVGCLVL .and. !Empty(VVG->VVG_CLVL)
		aAdd(aTemp,{"D1_CLVL"  ,VVG->VVG_CLVL       					,Nil})
	Endif      
	
	if lD1FCICOD .and. lVVGFCICD .and. !Empty(VVG->VVG_FCICOD)
		aAdd(aTemp,{"D1_FCICOD"  ,VVG->VVG_FCICOD     					,Nil})
	Endif


	if Len(aAutoAux) >= nCntFor
		for nCntFor2 := 1 to Len(aAutoAux[nCntFor])
			aAdd(aTemp,aAutoAux[nCntFor,nCntFor2])
		next
	endif
	//
	aAdd(aIteNFE,aclone(aTemp))
Next
//
If VVF->VVF_FORPRO == "0" //Formulario Proprio = Nao
	cFormul := "N"
Else
	cFormul := "S"
EndIf
//
If cCliForA == "C"
	DBSelectArea("SA1")
	DBSetOrder(1)
	DbSeek(xFilial("SA1")+VVF->VVF_CODFOR+VVF->VVF_LOJA)
Endif	
//
cEspecie:=Space(5)
cTiposDoc:=Alltrim(SuperGetMv('MV_ESPECIE'))
cTiposDoc:=StrTran(cTiposDoc,";",chr(13)+chr(10))
nLinhas:=MLCount(cTiposDoc)
For nL:=1 to nLinhas
	cEspecie:=Alltrim(StrTran(MemoLine(cTiposDoc,,nL),Chr(13),Chr(10)))
	nPosSign:=Rat("=",cEspecie)
	If nPosSign>0 .and. Alltrim(cSerie)==Alltrim(Substr(cEspecie,1,nPosSign-1)) // Heverson
		cEspecie:=Substr(cEspecie,nPosSign+1)
		SX5->(MsSeek(xFilial("SX5")+"42"+cEspecie))
		If SX5->(!Found())
			cEspecie:=Space(5)
		Endif
		Exit
	Else
		cEspecie:=Space(5)
	Endif
Next
//
//cF1Tipo := IIf(cX0OpeMov$"24" .and. cCliForA == "C","B",IIf(cX0OpeMov$ "5" .or. (cX0OpeMov $ "78" .and. cCliForA == "C"),"D","N"))
cF1Tipo := IIf(cCliForA == "C" .and. cX0OpeMov <> "5","B",IIf(cX0OpeMov$ "5","D","N"))

SA2->(DbGoTop())
SA2->(dbSeek(xFilial("SA2")+VVF->VVF_CODFOR+VVF->VVF_LOJA))
aAdd(aCabNFE,{"F1_TIPO"		, cF1Tipo	,Nil})
aAdd(aCabNFE,{"F1_FORMUL"	,cFormul       	 											,Nil})
aAdd(aCabNFE,{"F1_DOC"		,VVF->VVF_NUMNFI												,Nil})
aAdd(aCabNFE,{"F1_SERIE"	,VVF->VVF_SERNFI												,Nil})
If cF1Tipo <> "D"
	aAdd(aCabNFE,{"F1_COND"		,VVF->VVF_FORPAG 												,Nil})
Endif
aAdd(aCabNFE,{"F1_EMISSAO"	,VVF->VVF_DATEMI												,Nil})
aAdd(aCabNFE,{"F1_FORNECE"	,VVF->VVF_CODFOR												,Nil})
aAdd(aCabNFE,{"F1_LOJA"		,VVF->VVF_LOJA  												,Nil})
aAdd(aCabNFE,{"F1_DESPESA"	,VVF->VVF_DESACE  												,Nil})
aAdd(aCabNFE,{"F1_BRICMS"	,MaFisRet(,"NF_BASESOL")									,Nil})
aAdd(aCabNFE,{"F1_ICMSRET"	,MaFisRet(,"NF_VALSOL")										,Nil})
aAdd(aCabNFE,{"F1_FRETE"	,MaFisRet(,"NF_FRETE")										,Nil})
aAdd(aCabNFE,{"F1_SEGURO"	,MaFisRet(,"NF_SEGURO")										,Nil})
aAdd(aCabNFE,{"F1_VALMERC"	,MaFisRet(,"NF_VALMERC")									,Nil})
aAdd(aCabNFE,{"F1_VALBRUT"	,MaFisRet(,"NF_TOTAL")										,Nil})
aAdd(aCabNFE,{"F1_BASEICM"	,MaFisRet(,"NF_BASEICM")									,Nil})
aAdd(aCabNFE,{"F1_VALICM"	,MaFisRet(,"NF_VALICM")										,Nil})
aAdd(aCabNFE,{"F1_BASEIPI"	,MaFisRet(,"NF_BASEIPI")									,Nil})
aAdd(aCabNFE,{"F1_VALIPI"	,MaFisRet(,"NF_VALIPI")										,Nil})
aAdd(aCabNFE,{"F1_EST"		,iIf(cCliForA == "C",SA1->A1_EST,SA2->A2_EST)				,Nil})

If VVF->(FieldPos("VVF_PLIQUI")) > 0
	aAdd(aCabNFE,{"F1_PLIQUI"		,VVF->VVF_PLIQUI   ,Nil})
	aAdd(aCabNFE,{"F1_PBRUTO"		,VVF->VVF_PBRUTO   ,Nil})
endif
if VVF->(FieldPos("VVF_TRANSP")) > 0
	if !Empty(VVF->VVF_TRANSP)
		aAdd(aCabNFE,{"F1_TRANSP"  ,VVF->VVF_TRANSP  ,Nil})
		aAdd(aCabNFE,{"F1_ESPECI1",VVF->VVF_ESPEC1  ,Nil})
		aAdd(aCabNFE,{"F1_VOLUME1" ,VVF->VVF_VOLUM1  ,Nil})
		aAdd(aCabNFE,{"F1_ESPECI2",VVF->VVF_ESPEC2  ,Nil})
		aAdd(aCabNFE,{"F1_VOLUME2" ,VVF->VVF_VOLUM2  ,Nil})
		aAdd(aCabNFE,{"F1_ESPECI3",VVF->VVF_ESPEC3  ,Nil})
		aAdd(aCabNFE,{"F1_VOLUME3" ,VVF->VVF_VOLUM3  ,Nil})
		aAdd(aCabNFE,{"F1_ESPECI4",VVF->VVF_ESPEC4  ,Nil})
		aAdd(aCabNFE,{"F1_VOLUME4" ,VVF->VVF_VOLUM4  ,Nil})
	Endif
Endif

If (cPaisLoc == "BRA")
	If M->VVF_FORPRO == "1"//Formulario Proprio = Sim
		If VVF->(FieldPos("VVF_ESPECI")) <> 0 .AND. !Empty(VVF->VVF_ESPECI)
			aAdd(aCabNFE,{"F1_ESPECIE"	,VVF->VVF_ESPECI    ,Nil})
		Else
			aAdd(aCabNFE,{"F1_ESPECIE" , cEspecie ,Nil})
		Endif
		if VVF->(FieldPos("VVF_MENPAD")) > 0 .and. SF1->(FieldPos("F1_MENPAD")) > 0
			aAdd(aCabNFE,{"F1_MENPAD" , VVF->VVF_MENPAD ,Nil})
		Endif
		if VVF->(FieldPos("VVF_MENNOT")) > 0 .and. SF1->(FieldPos("F1_MENNOTA")) > 0
			aAdd(aCabNFE,{"F1_MENNOTA" , VVF->VVF_MENNOT ,Nil})
		Endif
	Else
		if VVF->(FieldPos("VVF_ESPECI")) <> 0 .and. !Empty(VVF->VVF_ESPECI)
			aAdd(aCabNFE,{"F1_ESPECIE" , VVF->VVF_ESPECI ,Nil})
		else
			aAdd(aCabNFE,{"F1_ESPECIE" ,GetNewPar("MV_ESPECNF","NF"),Nil})
		endif
	Endif
Else
	if cF1Tipo == "B"
		if lRemito
			aAdd(aCabNFE,{"F1_TIPODOC"	,"62"           												,Nil})
			aAdd(aCabNFE,{"F1_ESPECIE"	,"RCB"           												,Nil})
		else
			aAdd(aCabNFE,{"F1_TIPODOC"	,"12"           												,Nil})
			aAdd(aCabNFE,{"F1_ESPECIE"	,"NF"           												,Nil})
		endif
	elseif cF1Tipo == "D"
		if lRemito
			aAdd(aCabNFE,{"F1_TIPODOC"	,"51"           												,Nil})
			aAdd(aCabNFE,{"F1_ESPECIE"	,"RFD"           												,Nil})
		else
			aAdd(aCabNFE,{"F1_TIPODOC"	,"12"           												,Nil})
			aAdd(aCabNFE,{"F1_ESPECIE"	,"NF"           												,Nil})
		endif
	else // if cF1Tipo == "N"
		if lRemito
			aAdd(aCabNFE,{"F1_TIPODOC"	,"60"           												,Nil})
			aAdd(aCabNFE,{"F1_ESPECIE"	,"RCN"           												,Nil})
		else
			aAdd(aCabNFE,{"F1_TIPODOC"	,"10"           												,Nil})
			aAdd(aCabNFE,{"F1_ESPECIE"	,"NF"           												,Nil})
		endif
	endif
	aAdd(aCabNFE,{"F1_MOEDA"  ,1          ,NIL})
	aAdd(aCabNFE,{"F1_TXMOEDA",1          ,NIL})
endif

If VVF->(FieldPos("VVF_CHVNFE")) > 0
	aAdd(aCabNFE,{"F1_CHVNFE"		,VVF->VVF_CHVNFE   ,Nil})
endif

aAdd(aCabNFE,{"E2_NATUREZ"	,VVF->VVF_NATURE													,Nil})
//
// JANELA DE ABORTO
//
If VX000ABORT()
	RollBackSX8()
	Return .f.
EndIf
//
//Chamada do MATA103 (Nota Fiscal de Entrada)
//
SF1->(dbSetOrder(1))
SD1->(dbSetOrder(1))
SB1->(dbSetOrder(1))
//
DbSelectArea("SF1")
dbSetOrder(1)
If dbSeek(xFilial("SF1")+VVF->VVF_NUMNFI+VVF->VVF_SERNFI+VVF->VVF_CODFOR+;
	VVF->VVF_LOJA)
	DisarmTransaction()
	RollBackSX8()
	MsgInfo(STR0059,STR0017)//Numeracao de Nota Fiscal ja existente...","Atencao
	Return .f.
EndIf
//
nAnt    := MAFISSAVE()
MAFISEND()
// ORDENA OS VETORES DE INTEGRACAO
//FG_X3ORD("C",,aCabNFE)
//FG_X3ORD("I",,aIteNFE)
//
// CHAMADA DO MATA103 COM OS DADOS DA INTEGRACAO
//

// Chamada de PE Antes da gravação da chamada do ExecAuto do Mata103
If ExistBlock("VX000AIN")
	ExecBlock("VX000AIN",.f.,.f.,{nOpc,cX0OpeMov})
Endif
//

if !lRemito .and. M->VVF_FORPRO == "1" .and. xSX5NumNota[1] // Não é um Remito e Formulario Proprio = SIM
	cNumero := NxtSX5Nota(cSerie, NIL, GetNewPar("MV_TPNRNFS","1")) // Incrementa Nro Nota + 1
EndIf

If !(cPaisLoc == "BRA")
	if lRemito
		if cF1Tipo == "D"
			MsExecAuto({|x,y,z| Mata462DN(x,y,z) },aCabNFE,aIteNFE,3)
		else
			MsExecAuto({|x,y,z| MATA102N(x,y,z) },aCabNFE,aIteNFE,3)
		endif
	else
		MsExecAuto({|x,y,z| MATA101N(x,y,z) },aCabNFE,aIteNFE,3)
	endif
else
	aCampos := {}
	MSExecAuto({|x,y| MATA103(x,y)},aCabNFE,aIteNFE)
endif
//
MAFISRESTORE(nAnt)
//
If lMsErroAuto
	DisarmTransaction()
	RollBackSX8()
	Return .f.
EndIf
// JANELA DE ABORTO
If VX000ABORT()
	DisarmTransaction()
	RollBackSX8()
	Return .f.
EndIf

if cX0OpeMov == "0" // Entrada p/ Compra
	For i := 1 to Len(aVV1)   
		dbSelectArea("VV1")
		dbGoto(aVV1[i,1])
		cQuery := "SELECT VVA.R_E_C_N_O_ AS RECVVA "
		cQuery +=  " FROM " + RetSqlName("VVA") + " VVA "
		cQuery += "INNER JOIN "+RetSQLName("VV9")+" VV9 ON  VV9.VV9_FILIAL  = VVA.VVA_FILIAL AND VV9.VV9_NUMATE = VVA.VVA_NUMTRA AND VV9.VV9_STATUS NOT IN ('F','C') AND VV9.D_E_L_E_T_=' ' "
		If lVV1Comp // VV1 Compartilhado
			cQuery += " WHERE VVA.VVA_FILIAL IN " + cFilVVA + " AND "
		Else // VV1 Exclusivo
			cQuery += " WHERE VVA.VVA_FILIAL = '" + cFilVV1 + "' AND "
		Endif
		cQuery += "VVA.VVA_CHAINT = '" + VV1->VV1_CHAINT + "' AND VVA.D_E_L_E_T_ = ' '"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSqlVVA, .F., .T. )
		While !(cSqlVVA)->(Eof())
			DBSelectArea("VVA")
	       	DbGoTo((cSqlVVA)->(RECVVA))
			RecLock("VVA",.f.)
			If VVA->(FieldPos("VVA_CODMAR")) > 0 .and. !Empty(VVA->VVA_CODMAR) 
				VVA->VVA_VCAVEI := FGX_CUSVEI(VVA->VVA_CHAINT , VVA->VVA_CODMAR , VVA->VVA_MODVEI , VV2->VV2_SEGMOD , VVA->VVA_CORVEI , dDataBase )
			Else
				VVA->VVA_VCAVEI := FGX_CUSVEI(VVA->VVA_CHAINT , VV1->VV1_CODMAR , VV1->VV1_MODVEI , VV2->VV2_SEGMOD , VV1->VV1_CORVEI , dDataBase )
			EndIf	
			VVA->VVA_TOTCUS := FG_FORMULA(GetNewPar("MV_TOTCUFN","VVA->VVA_VCAVEI-VVA->VVA_REDCUS+VVA->VVA_JUREST+VVA->VVA_ACESSO+VVA->VVA_VDESCO+VVA->VVA_PISENT+VVA->VVA_COFENT"))
			VVA->VVA_TOTIMP := VVA->VVA_ICMVEN+VVA->VVA_ISSCVD+VVA->VVA_PISVEN+VVA->VVA_COFVEN+VVA->VVA_ISSRTE+VVA->VVA_PISRTE+VVA->VVA_ISSBFB+VVA->VVA_PISBFB
			VVA->VVA_LUCBRU := VVA->VVA_FATTOT-VVA->VVA_TOTIMP-VVA->VVA_VCAVEI
			VVA->VVA_LUCLQ1 := VVA->VVA_LUCBRU-VVA->VVA_JUREST-VVA->VVA_ACESSO-VVA->VVA_VDESCO-VVA->VVA_DESCLI-VVA->VVA_SEGVIA-VVA->VVA_VALASS-VVA->VVA_VALREV-VVA->VVA_DESVEI-VVA->VVA_ASSIMP-VVA->VVA_COMVDE-VVA->VVA_COMGER-VVA->VVA_COMPAT //LUCRO MARGINAL
			VVA->VVA_LUCLQ2 := VVA->VVA_LUCLQ1-VVA->VVA_DESFIX+(VVA->VVA_REDCUS+VVA->VVA_RECVEI-VVA->VVA_DSPFIN)
			MsUnlock()			
			dbSelectArea(cSqlVVA)
			(cSqlVVA)->(dbSkip())
		Enddo	
		(cSqlVVA)->(DbCloseArea())
	Next	
Endif

If M->VVF_FORPRO == "1" // Formulario Proprio = SIM
	DbSelectArea("VVF")
	RecLock("VVF",.f.)
	VVF->VVF_NUMNFI := SF1->F1_DOC
	MsUnlock()
	cNumero := SF1->F1_DOC
	M->VVF_NUMNFI := cNumero
Endif
//
if cX0OpeMov $ "03" // Compra e Transferencia
	//
	dbSelectArea("SD1")
	dbSetOrder(1)
	dbSelectArea("VVG")
	dbSetOrder(1)
	//
	If dbSeek(xFilial("VVG")+VVF->VVF_TRACPA)
		
		While !EOF() .and. VVG->VVG_FILIAL == VVF->VVF_FILIAL .and. VVG->VVG_TRACPA == VVF->VVF_TRACPA
			
			DbSelectArea("SB1")
			DbSetOrder(7)
			If DBSeek(xFilial("SB1")+cGruVei+VVG->VVG_CHAINT)
				
				If SD1->(dbSeek(xFilial("SD1")+VVF->VVF_NUMNFI+VVF->VVF_SERNFI+VVF->VVF_CODFOR+VVF->VVF_LOJA+SB1->B1_COD))
					RecLock("VVG",.F.)
					VVG->VVG_VCNVEI := SD1->D1_CUSTO
					MsUnLock()
				EndIf
				DbSelectArea("SB1")
				RecLock("SB1",.F.)
				SB1->B1_UPRC   := SD1->D1_CUSTO
				MsUnlock()
				
			Endif
			
			If cUsaGrVA == "1" // Usa Veiculos de forma Agrupada por Modelo no SB1
				DBSelectArea("VV2")
				DBSetOrder(1)
				DbSeek(xFilial("VV2")+VV1->VV1_CODMAR+VV1->VV1_MODVEI)
				DbSelectArea("SB1")
				DbSetOrder(1)
				If DBSeek(xFilial("SB1")+VV2->VV2_PRODUT)
					RecLock("SB1",.F.)
					SB1->B1_UPRC   := SD1->D1_CUSTO
					MsUnlock()
				Endif
			Endif
			
			dbSelectArea("VVG")
			DbSkip()
		Enddo
	Endif
	//
Endif
//
If VVG->(FieldPos("VVG_NUMPED"))>0 .and. !Empty(VVG->VVG_NUMPED)
	//VVF=Cabecalho da entrada de veiculo / VVG=Itens da entrada de veiculo
	dbSelectArea("VVG")
	dbSetOrder(1)
	If dbSeek(xFilial("VVG")+VVF->VVF_TRACPA)
		
		While !EOF() .and. VVG->VVG_FILIAL == VVF->VVF_FILIAL .and. VVG->VVG_TRACPA == VVF->VVF_TRACPA
			//verifica se existe o pedido
			dbSelectArea("SC7")
			dbSetOrder(1)
			If dbSeek(xFilial("SC7")+VVG->VVG_NUMPED+VVG->VVG_ITPED)
				if 	SC7->C7_ENCER == "E" //Encerrado
					MsgStop(STR0084+Alltrim(SC7->C7_PRODUTO),STR0017) //"Não há saldo suficiente no pedido de compra para o produto "
					DisarmTransaction()
					RollBackSX8()
					Return .f.
				endif
				// Grava os dados na tabela SC7
				RecLock("SC7",.F.)
				SC7->C7_QUJE := SC7->C7_QUJE + 1     //Sempre somo um pq no VVG cada item eh um registro
				//Verifica Saldo Pedido
				If SC7->C7_QUANT == SC7->C7_QUJE
					SC7->C7_ENCER := "E" //Encerrado
				EndIf
				MsUnLock()
				//Localiza o codigo do produto no SB1
				DBSelectArea("SB1")
				DBSetOrder(7)
				DBSeek(xFilial("SB1")+cGruVei+VVG->VVG_CHAINT)
				//Grava dados SD1
				dbSelectArea("SD1")
				dbSetOrder(1)
				If dbSeek(xFilial("SD1")+VVF->VVF_NUMNFI+VVF->VVF_SERNFI+VVF->VVF_CODFOR+VVF->VVF_LOJA+SB1->B1_COD)
					RecLock("SD1",.F.)
					D1_PEDIDO := VVG->VVG_NUMPED
					D1_ITEMPC := VVG->VVG_ITPED
					MsUnLock()
				EndIf
				
			EndIf
			
			dbSelectArea("VVG")
			DbSkip()
		Enddo
	EndIf
EndIf

//#############################################################################
//# Gravacao dos Titulos a Pagar                                              #
//#############################################################################
// TODO: Considera Beneficiamento na geracao do titulo?
DBSelectArea("SF1")
DBSetOrder(1)
DbSeek(xFilial("SF1")+VVF->VVF_NUMNFI+VVF->VVF_SERNFI+VVF->VVF_CODFOR+VVF->VVF_LOJA)
//
dbSelectArea("VVF")
RecLock("VVF",.f.)
if VVF->(FieldPos("VVF_TIPO")) > 0
	VVF->VVF_TIPO := SF1->F1_TIPO
Endif
if VVF->(FieldPos("VVF_RECSF1")) > 0
	VVF->VVF_RECSF1 := SF1->(Recno())
Endif
MsUnlock()


DBSelectArea("SE4")
DBSetOrder(1)
DBSeek(xFilial("SE4")+SF1->F1_COND)
lGeraTitulo:= (SE4->E4_TIPO == "A" .and. !lLivreDebito .and. Alltrim(SF4->F4_DUPLIC) == "S" .and. cX0OpeMov != "5")
//

If lGeraTitulo
	dbSelectArea("SF1")
	RecLock("SF1",.f.)
	SF1->F1_DUPL    := SF1->F1_DOC
	SF1->F1_PREFIXO := &(GetNewPar("MV_2DUPREF","cSerie"))
	MsUnlock()
	//
	cCodBco2 := M->VVF_CODBCO
	cNumBord2:= ""
	dDatBord2:= cTod("")
	FG_Seek("SA6","cCodBco2",1,.f.)
	If SA6->A6_BORD == "0"
		cNumBord2 := "BCO"+SA6->A6_COD
		dDatBord2 := dDataBase
	EndIf
	For nCntFor := 1 to Len(aIteParc)
		aVetDesp := {}
		aAdd(aVetDesp,{"E2_PREFIXO"  ,&(GetNewPar("MV_2DUPREF","cSerie"))		,Nil})
		aAdd(aVetDesp,{"E2_NUM"      ,VVF->VVF_NUMNFI    								,Nil})
		aAdd(aVetDesp,{"E2_TIPO"     ,Iif(cX0OpeMov$"245","NCC","DP ")				,Nil})
		aAdd(aVetDesp,{"E2_NATUREZ"  ,VVF->VVF_NATURE    								,Nil})
		aAdd(aVetDesp,{"E2_PARCELA"  ,Strzero(nCntFor,TamSx3("E2_PARCELA")[1])	,Nil})
		aAdd(aVetDesp,{"E2_FORNECE"  ,M->VVF_CODFOR      								,Nil})
		aAdd(aVetDesp,{"E2_LOJA"     ,M->VVF_LOJA        								,Nil})
		aAdd(aVetDesp,{"E2_EMISSAO"  ,dDataBase											,Nil})
		aAdd(aVetDesp,{"E2_VENCTO"   ,aIteParc[nCntFor,1]								,Nil})
		aAdd(aVetDesp,{"E2_VALOR"    ,aIteParc[nCntFor,2]								,Nil})
		aAdd(aVetDesp,{"E2_VLCRUZ"   ,aIteParc[nCntFor,2]								,Nil})
		aAdd(aVetDesp,{"E2_NUMBOR"   ,cNumBord2   							       	,Nil})
		aAdd(aVetDesp,{"E2_PORTADO"  ,cCodBco2    							      	,Nil})
		pergunte("FIN050",.F.)
		MsExecAuto({|x,y,z| FINA050(x,y,z)},aVetDesp)
		If lMsErroAuto
			DisarmTransaction()
			RollBackSX8()
			Return .F.
		EndIf
		cAliAntG := alias()
		DbSelectArea("SE2")
		reclock("SE2",.f.)
		SE2->E2_ORIGEM := "MATA100"
		SE2->E2_LA := "S"
		msunlock()
		DBSelectArea(cAliAntG)
	Next
EndIf
//#############################################################################
//# Fim da Emissao da Nota Fiscal de Entrada                                  #
//#############################################################################
MAFISEND()
// JANELA DE ABORTO
If VX000ABORT()
	RollBackSX8()
	Return .f.
EndIf

if cX0OpeMov $ "5/7/8" // DEVOLUCAO/ RETORNO DE REMESSA/ RETORNO DE CONSIGNADO
	// ATUALIZA O STATUS DA NF PARA DEVOLVIDA
	cChave := ""
	if Len(aAutoAux) > 0
		nPos := ascan(aAutoAux[1],{|x| x[1] == "D1_NFORI" })
		if nPos != 0
			cChave := aAutoAux[1,nPos,2]
		endif
		nPos := ascan(aAutoAux[1],{|x| x[1] == "D1_SERIORI" })
		if nPos != 0
			cChave += aAutoAux[1,nPos,2]
		endif
		DBSelectArea("VV0")
		DBSetOrder(4)
		if DBSeek(xFilial("VV0")+cChave)
			reclock("VV0",.f.)
			VV0->VV0_SITNFI := "2"
			msunlock()
		endif
	endif
endif
// ###############################################
// ATUALIZA O STATUS DO VEICULO                  #
// ###############################################
// ALTERA STATUS DOS VEICULOS
aChassiMov := {}

For nCntFor = 1 to len(acols)
	n = nCntFor
	// pula registros deletados
	If aCols[nCntFor,len(aHeader)+1]
		loop
	EndIf
	aAdd(aChassiMov,{aCols[nCntFor,FG_POSVAR("VVG_CHAINT")],aCols[nCntFor,FG_POSVAR("VVG_CHASSI")]})
	dbSelectArea("SB1")
	dbSetOrder(7)
	DBSelectArea("SF4")
	DBSetOrder(1)
	DBSeek(xFilial("SF4")+aCols[nCntFor,FG_POSVAR("VVG_CODTES")])
	if SF4->F4_ESTOQUE == "S" .and. SF4->F4_PODER3 == "N"
		dbSelectArea("SB1")
		dbSetOrder(7)
		If dbSeek(xFilial("SB1")+cGruVei+aChassiMov[Len(aChassiMov),1])
			If cUsaGrVA == "1" // Usa Veiculos de forma Agrupada por Modelo no SB1
				DBSelectArea("VV1")
				DBSetOrder(2)
				DBSeek(xFilial("VV1")+aChassiMov[Len(aChassiMov),2])
				DBSelectArea("VV2")
				DBSetOrder(1)
				DbSeek(xFilial("VV2")+VV1->VV1_CODMAR+VV1->VV1_MODVEI)
				DbSelectArea("SB1")
				DbSetOrder(1)
				DBSeek(xFilial("SB1")+VV2->VV2_PRODUT)
			Endif
			
			/* retirada no chamado TVTZAB - Manoel / Alexandre / Otavio  (10/08/2016)
			
			DBSetOrder(1)
			// Movimentacao interna do veiculo
			aItensNew := {}
			cDocumento  := Criavar("D3_DOC")
			cDocumento	:= IIf(Empty(cDocumento),NextNumero("SD3",2,"D3_DOC",.T.),cDocumento)
			cDocumento	:= A261RetINV(cDocumento)
			aadd ( aItensNew,{cDocumento,dDataBase})
			If GetMV("MV_INTDL") <> "S"
				aadd ( aItensNew,{SB1->B1_COD, SB1->B1_DESC, SB1->B1_UM, SB1->B1_LOCPAD , SPACE(TamSX3("D3_LOCALIZ")[1]) ,;
				SB1->B1_COD, SB1->B1_DESC, SB1->B1_UM, SB1->B1_LOCPAD , cLocaliz ,;
				"" , "" , "", ;
				criavar('D3_DTVALID'), criavar('D3_POTENCI'), 1 , criavar("D3_QTSEGUM") ,;
				criavar("D3_ESTORNO"), criavar("D3_NUMSEQ"), criavar("D3_LOTECTL"), criavar("D3_DTVALID"), criavar("D3_ITEMGRD")} )
			Else
				aadd ( aItensNew,{SB1->B1_COD, SB1->B1_DESC, SB1->B1_UM, SB1->B1_LOCPAD , SPACE(TamSX3("D3_LOCALIZ")[1]) ,;
				SB1->B1_COD, SB1->B1_DESC, SB1->B1_UM, SB1->B1_LOCPAD , cLocaliz ,;
				"" , "" , "", ;
				criavar('D3_DTVALID'), criavar('D3_POTENCI'), 1 , criavar("D3_QTSEGUM") ,;
				criavar("D3_ESTORNO"), criavar("D3_NUMSEQ"), criavar("D3_LOTECTL"), criavar("D3_DTVALID"),criavar("D3_SERVIC"), criavar("D3_ITEMGRD")} )
			Endif
			lMSErroAuto := .f.
			MSExecAuto({|x| MATA261(x)},aItensNew)
			If lMsErroAuto
				DisarmTransaction()
				RollBackSX8()
				Return .F.
			EndIf
			
			//retirada no chamado TVTZAB - Manoel / Alexandre / Otavio  (10/08/2016)
			
			*/
			
			
			//Retirado comentario a pedido do luis
			// 		Altera a LOCALIZACAO no SB5 //
			dbSelectArea("SB1")
			dbSetOrder(7)
			If dbSeek(xFilial("SB1")+cGruVei+VV1->VV1_CHAINT)
				If cUsaGrVA == "1" // Usa Veiculos de forma Agrupada por Modelo no SB1
					DBSelectArea("VV2")
					DBSetOrder(1)
					DbSeek(xFilial("VV2")+VV1->VV1_CODMAR+VV1->VV1_MODVEI)
					DbSelectArea("SB1")
					DbSetOrder(1)
					DBSeek(xFilial("SB1")+VV2->VV2_PRODUT)
				Endif
				DbSelectArea("SB5")
				DbSetOrder(1)
				DbSeek( xFilial("SB5") + SB1->B1_COD )
				RecLock("SB5",!Found())
				SB5->B5_FILIAL  := xFilial("SB5")
				SB5->B5_COD     := SB1->B1_COD
				SB5->B5_LOCALI2 := M->VVG_LOCALIZ //GetNewPar("MV_RECVEIC","RECEPCAO VEIC")
				MsUnlock()
			Endif
		EndIf
	endif
	// ATUALIZA IMOBILIZADO	
	If ( Alltrim(SF4->F4_CF) == "1551" .or. SF4->F4_OPEMOV == "07" ) .and. VV1->VV1_IMOBI $ "0. "                                                                                                           
		DbSelectArea("VV1")
		RecLock("VV1",.f.)		
		VV1->VV1_IMOBI := "1"	// Imobilizado
		MsUnlock()
	Endif

Next

If cX0OpeMov <> "0" .and. cX0OpeMov <> "7" .and. cX0OpeMov <> "8"  // Diferente de Entrada por  0-Compra  7-Ret.Remessa  8-Ret.Consignacao
	////////////////////////////////////////
	// Levanta todas as Filiais VVA / VVD //
	////////////////////////////////////////
	cVVAFil := ""
	cQuery  := "SELECT DISTINCT VVA_FILIAL FROM "+RetSQLName("VVA")+" WHERE D_E_L_E_T_=' '"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlAux , .F., .T. )
	While !( cQAlAux )->( Eof() )
		cVVAFil += "'"+( cQAlAux )->( VVA_FILIAL )+"',"
		( cQAlAux )->( dbSkip() )
	EndDo
	( cQAlAux )->( dbCloseArea() )
	cVVAFil := IIf(!Empty(cVVAFil),left(cVVAFil,len(cVVAFil)-1),"'"+xFilial("VVA")+"'")
	//
	cVVDFil := ""
	cQuery  := "SELECT DISTINCT VVD_FILIAL FROM "+RetSQLName("VVD")+" WHERE D_E_L_E_T_=' '"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlAux , .F., .T. )
	While !( cQAlAux )->( Eof() )
		cVVDFil += "'"+( cQAlAux )->( VVD_FILIAL )+"',"
		( cQAlAux )->( dbSkip() )
	EndDo
	( cQAlAux )->( dbCloseArea() )
	cVVDFil := IIf(!Empty(cVVDFil),left(cVVDFil,len(cVVDFil)-1),"'"+xFilial("VVD")+"'")
	//
	For nCntFor := 1 to Len(aChassiMov)
		/////////
		// VV1 //
		/////////
		VV1->(DbSetOrder(1)) // CHAINT
		VV1->(DbSeek(xFilial("VV1")+aChassiMov[nCntFor,1])) // CHAINT
		/////////
		// VVA //
		/////////
		cQuery := "SELECT R_E_C_N_O_ RECVVA FROM "+RetSQLName("VVA")+" WHERE "
		cQuery += "VVA_FILIAL IN ("+cVVAFil+") AND VVA_CHAINT='"+VV1->VV1_CHAINT+"' AND "
		cQuery += "VVA_FILENT='"+VV1->VV1_FILENT+"' AND VVA_TRACPA='"+VV1->VV1_TRACPA+"' AND D_E_L_E_T_=' '"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlAux , .F., .T. )
		While !( cQAlAux )->( Eof() )
			DbSelectArea("VVA")
			DbGoto(( cQAlAux )->( RECVVA ))
			RecLock("VVA",.f.)
			VVA->VVA_FILENT := VVF->VVF_FILIAL // Novo FILENT
			VVA->VVA_TRACPA := VVF->VVF_TRACPA // Novo TRACPA
			MsUnLock()
			( cQAlAux )->( dbSkip() )
		EndDo
		( cQAlAux )->( dbCloseArea() )
		/////////
		// VVD //
		/////////
		cQuery := "SELECT R_E_C_N_O_ RECVVD FROM "+RetSQLName("VVD")+" WHERE "
		cQuery += "VVD_FILIAL IN ("+cVVDFil+") AND VVD_CHAINT='"+VV1->VV1_CHAINT+"' AND "
		cQuery += "VVD_FILIAL='"+VV1->VV1_FILENT+"' AND VVD_TRACPA='"+VV1->VV1_TRACPA+"' AND D_E_L_E_T_=' '"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlAux , .F., .T. )
		While !( cQAlAux )->( Eof() )
			DbSelectArea("VVD")
			DbGoto(( cQAlAux )->( RECVVD ))
			RecLock("VVD",.f.)
			VVD->VVD_FILIAL := VVF->VVF_FILIAL // Novo FILENT
			VVD->VVD_TRACPA := VVF->VVF_TRACPA // Novo TRACPA
			MsUnLock()
			( cQAlAux )->( dbSkip() )
		EndDo
		( cQAlAux )->( dbCloseArea() )

	Next
EndIf
//
End Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ TEMPORARIO - Desbloqueia SX6 pois a MAPVLNFS esta na dentro da Transacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX6")
MsRUnLock()

If !lMsErroAuto
	//
	// ALTERA STATUS DOS VEICULOS
	For nCntFor := 1 to Len(aChassiMov)
		//
		FGX_AMOVVEI(xFilial("VV1"),aChassiMov[nCntFor,2])
		VV1->(dbSetOrder(2))
		VV1->(DBSEEK(xFilial("VV1")+aChassiMov[nCntFor,2]))
		If GetNewPar("MV_PERGVTR","N") == "S"
			
			If VV1->VV1_SITVEI == "0"
				// Declaracao da ParamBox
				aRet := {}
				aParamBox := {}
				aCombo := {"0-"+OemtoAnsi(STR0091),"2-"+OemtoAnsi(STR0092)}
				aAdd(aParamBox,{2,OemtoAnsi(STR0093),"1",aCombo,70,"",.F.}) // Tipo caractere
				//
				While !(ParamBox(aParamBox,"",@aRet))
				Enddo
				//
				cSitVei := Left(aRet[1],1)
				If cSitVei == "2"
					RecLock("VV1",.f.)
					VV1->VV1_SITVEI := cSitVei
					MsUnlock()
					If VV1->VV1_SITVEI == "2"
						DbSelectArea("VZK")
						RecLock("VZK",.t.)
						VZK_FILIAL := xFilial("VZK")
						VZK_CHASSI := VV1->VV1_CHASSI
						VZK_NUMNFI := VVF->VVF_NUMNFI
						VZK_SERNFI := VVF->VVF_SERNFI
						VZK_CODFOR := VVF->VVF_CODFOR
						VZK_LOJA   := VVF->VVF_LOJA
						VZK_DATENT := dDataBase // Data de Entrada do Veiculo em Transito
						MsUnlock()
					Endif
				Endif
			Endif
		Endif
		
		If FindFunction("VXX04REVJ1")
			VXX04REVJ1(aChassiMov[nCntFor,2],"","1")//realiza a reserva do veiculo - VEIXX004
		EndIf
		
	next
	//
	dbSelectArea("VVF")
	//
	//ConfirmSx8()
	//
	If VVF->VVF_FORPRO == "1"
		If ExistBlock("NFENTVEI")
			//Impressao da Nota Fiscal de Entrada
			ExecBlock("NFENTVEI",.f.,.f.,{VVF->VVF_NUMNFI,VVF->VVF_SERNFI,VVF->VVF_CODFOR,VVF->VVF_LOJA})
		Endif
	Endif
	//
	if lMostraMsg
		FMX_TELAINF( "1" , { { Alltrim(VVF->VVF_SERNFI) , Alltrim(VVF->VVF_NUMNFI) , STR0060 } } ) // "EMITIDO"
	endif
	
	// Imprime termo de responsabilidade de multas do veiculo
	if GetNewPar("MV_RESPMUL","1") == "2"
		If ExistBlock("VA610MUL")
			ExecBlock("VA610MUL",.f.,.f.,{"2"})
		Endif
	Endif
EndIf

//
Return(.t.)
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000CANCEL | Autor |  Luis Delorme         | Data | 31/07/00 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o |Cancelamento de Nota Fiscal - Veiculos Normais                |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000CANCEL()
Local nCntFor
Local cNumTit
Local cPrefOri   := GetNewPar("MV_PREFVEI","VEI")
Local lMVBCRVEIU := (GetNewPar("MV_BCRVEIU","S") == "S")
Local cAliasSE1  := "TSE1"
Local aUltMov    := {}
Local nRecSF4    := 0
Local nRecVV1    := 0

//
// VERIFICA SE A NF ESTA CANCELADA OU DEVOLVIDA
If VVF->VVF_SITNFI # "1"   // NF nao-valida
	MsgInfo(STR0062 ,STR0017) //Nota Fiscal esta cancelada ou devolvida # atencao
	lMsErroAuto := .t.
	Return .f.
EndIf
//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Ponto de Entrada para validacao do Cancelamento de NF |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("VX000CNF")
	lRet := ExecBlock("VX000CNF",.f.,.f.)
	If !lRet
		lMsErroAuto := .t.
		Return.f.
	EndIf
EndIf
//
DBSelectArea("SF1")
DBSetOrder(1)
If !dbSeek(xFilial("SF1") + VVF->VVF_NUMNFI + VVF->VVF_SERNFI + VVF->VVF_CODFOR +;
	VVF->VVF_LOJA)
	MsgInfo(STR0071,STR0053+": VX000E05")//Ocorreu um erro inesperado # Favor contactar o administrador do sistema.","Codigo
	lMsErroAuto := .t.
	Return .f.
EndIf
//
dbSelectArea("SD1")
dbSetOrder(1)
If !dbSeek(xFilial("SD1") + VVF->VVF_NUMNFI + VVF->VVF_SERNFI + VVF->VVF_CODFOR + VVF->VVF_LOJA)
	MsgInfo(STR0071 + ": VX000E06")//Ocorreu um erro inesperado # Favor contactar o administrador do sistema.","Codigo
	lMsErroAuto := .t.
	Return .f.
EndIf
// ARMAZENA A NF DE ORIGEM PARA ALTERAR STATUS DELA PARA
// VALIDA CASO HAJA CANCELAMENTO (quando cX0OpeMov = "5")
cChaveOri := SD1->D1_NFORI+SD1->D1_SERIORI
//
cStrSE2 := xFilial("SE2")+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_PREFIXO+SF1->F1_DOC
//
// Se existir Frete para a NF a ser cancelada, deve-se excluir o Conhecimento para
// so depois cancelar a NF Entrada. Caso haja mais NF's referente ao Conhecimento,
// deve-se incluir novamente este Conhecimento para ratear novamente seu valor as
// NF's restantes
//
For nCntFor = 1 to len(acols)
	n = nCntFor
	// pula registros deletados
	If aCols[nCntFor,len(aHeader)+1]
		loop
	EndIf
	// JANELA DE ABORTO
	If VX000ABORT()
		Return .f.
	EndIf
	//
	// VERIFICAR SE A MOVIMENTACAO SELECIONADA EH A ULTIMA
	//
	FGX_AMOVVEI(xFilial("VV1"),aCols[nCntFor,FG_POSVAR("VVG_CHASSI")])
	DBSelectArea("VV1")
	DBSetOrder(2)
	DBSeek(xFilial("VV1")+aCols[nCntFor,FG_POSVAR("VVG_CHASSI")])
	If !(FM_PILHA("VEIXA040")) 
		aUltMov := FGX_VEIMOVS( aCols[nCntFor,FG_POSVAR("VVG_CHASSI")] , , )
		If len(aUltMov) > 0
			If aUltMov[1,1] == "S" .or. aUltMov[1,2] <> VVF->VVF_FILIAL .or. aUltMov[1,3] <> VVF->VVF_TRACPA
				MsgStop(STR0027+CHR(13)+CHR(10)+CHR(13)+CHR(10)+;
				STR0064+" "+;
				STR0065+CHR(13)+CHR(10)+CHR(13)+CHR(10)+;
				STR0066+": "+Alltrim(VV1->VV1_CHASSI),STR0017) ////Impossivel continuar # Um dos veiculos constantes da nota fiscal sofreu movimentacao # posterior a sua emissao # Chassi # Atencao
				lMSErroAuto := .t.
				Return .f.
			EndIf
		EndIf
	EndIf
Next
//#################################################################
//# Montagem dos Itens para integracao MATA103                    #
//#################################################################
aIteNFE := {}
BEGIN TRANSACTION
//
DbSelectArea("VS9")
if cX0OpeMov == "0" .and. VS9->(FieldPos("VS9_PARCEL"))>0
	
	cQryAl001 := GetNextAlias()
	cQuery := "SELECT VS9.VS9_PARCEL, VS9.VS9_TIPPAG, VS9.VS9_NUMIDE, VS9.R_E_C_N_O_ VS9RECNO, VAZ.R_E_C_N_O_ VAZRECNO , VV0_NUMNFI , VV0_NUMTRA "
	cQuery +=  " FROM "+RetSqlName("VAZ")+" VAZ JOIN "+RetSqlName("VS9")+" VS9 ON VS9.VS9_FILIAL ='"+xFilial("VS9")+"' AND VS9.VS9_REFPAG = VAZ.VAZ_CODIGO AND VS9.D_E_L_E_T_=' ' "
	cQuery +=  " JOIN "+RetSqlName("VV0")+" VV0 ON VV0.VV0_FILIAL = '"+xFilial("VV0")+"' AND VV0.VV0_NUMTRA = VS9.VS9_NUMIDE AND VV0.D_E_L_E_T_ = ' '"
	cQuery += " WHERE VAZ.VAZ_FILIAL ='"+xFilial("VAZ")+"'"
	cQuery +=   " AND VAZ.VAZ_TRACPA ='" + VVF->VVF_TRACPA + "'"
	cQuery +=   " AND VAZ.VAZ_FILENT ='" + VVF->VVF_FILIAL + "'"
	cQuery +=   " AND VAZ.D_E_L_E_T_ =' ' "
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryAl001, .F., .T. )
	While !(cQryAl001)->(Eof())
		
		// Estorna a baixa do titulo referente ao veiculo usado utilizado em atendimento
		If lMVBCRVEIU
			cNumTit := "V"+Right(( cQryAl001 )->( VV0_NUMTRA ),TamSx3("E1_NUM")[1]-1)
			If GetNewPar("MV_TITATEN","0") == "0" // Gera Titulo na Finalizacao
				If !Empty(( cQryAl001 )->( VV0_NUMNFI ))
					cNumTit := ( cQryAl001 )->( VV0_NUMNFI )
				EndIf
			EndIf
			
			cQuery := "SELECT E1_PREFIXO , E1_NUM , E1_PARCELA , E1_TIPO "
			cQuery +=  " FROM " + RetSQLName("SE1") + " SE1 "
			cQuery += " WHERE SE1.E1_FILIAL='" + xFilial("SE1") + "'"
			cQuery +=   " AND SE1.E1_NUM='"+cNumTit+"'"
			cQuery +=   " AND SE1.E1_PREFORI='"+cPrefOri+"'"
			cQuery +=   " AND SE1.E1_PARCELA='"+Alltrim((cQryAl001)->VS9_PARCEL)+"'"
			cQuery +=   " AND SE1.E1_TIPO='"+Alltrim((cQryAl001)->VS9_TIPPAG)+"'"
			cQuery +=   " AND SE1.D_E_L_E_T_=' '"
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasSE1, .F., .T. )
			If !(cAliasSE1)->(Eof())
				aBaixa  := {{"E1_PREFIXO"	,(cAliasSE1)->E1_PREFIXO	,Nil } ,;
				{"E1_NUM"		,(cAliasSE1)->E1_NUM		,Nil } ,;
				{"E1_PARCELA"	,(cAliasSE1)->E1_PARCELA	,Nil } ,;
				{"E1_TIPO"		,(cAliasSE1)->E1_TIPO	,Nil } ,;
				{"AUTMOTBX"		,"NOR"		,Nil } ,;
				{"AUTDTBAIXA"	,dDataBase	,Nil } ,;
				{"AUTDTCREDITO"	,dDataBase	,Nil }}
				//
				MSExecAuto({|x,y| FINA070(x,y)},aBaixa,5)
				//
				If lMsErroAuto
					(cQryAl001)->(dbCloseArea())
					(cAliasSE1)->(dbCloseArea())
					dbSelectArea(VVF)
					DisarmTransaction()
					MostraErro()
					Return .f.
				EndIf
			EndIf
			(cAliasSE1)->(dbCloseArea())
			//
			DBSelectArea("VS9")
			DBGoto((cQryAl001)->(VS9RECNO))
			reclock("VS9",.f.)
			VS9->VS9_DATBAI := ctod("00/00/00")
			msunlock()
			//
		EndIf
		//
		
		DBSelectArea("VAZ")
		DBGoto((cQryAl001)->(VAZRECNO))
		reclock("VAZ",.f.)
		VAZ->VAZ_TRACPA := ""
		VAZ->VAZ_FILENT := ""
		msunlock()
		
		(cQryAl001)->(DBSkip())
		
	End
	(cQryAl001)->(dbCloseArea())
	dbSelectArea("VVF")
	
endif
//
While !eof() .and. xFilial("SD1")+VVF->VVF_NUMNFI+VVF->VVF_SERNFI+VVF->VVF_CODFOR+VVF->VVF_LOJA == ;
	SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA
	aTemp := {}
	//
	aAdd(aTemp,{"D1_DOC"     	,SD1->D1_DOC		,Nil})
	aAdd(aTemp,{"D1_SERIE"   	,SD1->D1_SERIE		,Nil})
	aAdd(aTemp,{"D1_FORNECE" 	,SD1->D1_FORNECE	,Nil})
	aAdd(aTemp,{"D1_LOJA"		,SD1->D1_LOJA		,Nil})
	aAdd(aTemp,{"D1_COD"     	,SD1->D1_COD		,Nil})
	aAdd(aTemp,{"D1_ITEM"    	,SD1->D1_ITEM		,Nil})
	//
	aAdd(aIteNFE,aclone(aTemp))
	//
	// Decrementa Localização
	//
	if GetNewPar("MV_LOCVZL","N")=="S"  // USA LOCALIZACAO DE VEICULOS
		DBSelectArea("SB1")
		DBSetOrder(1)
		DBSeek(xFilial("SB1")+SD1->D1_COD)
		//
		DBSelectArea("SB5")
		DBSetOrder(1)
		DBSeek(xFilial("SB5")+SD1->D1_COD)
		//
		if DBSeek(xFilial("VZL")+SB1->B1_LOCPAD + SB5->B5_LOCALI2)
			if VZL->VZL_QTDATU > 0
				reclock("VZL",.f.)
				VZL->VZL_QTDATU := VZL->VZL_QTDATU - 1
				msunlock()
			endif
		endif
		//
	endif
	//
	DBSelectArea("SD1")
	DbSkip()
	//
enddo
//#############################################################################
//# Montagem do cabecalho para integracao MATA103                             #
//#############################################################################
aCabNFE   := {}
//
aAdd(aCabNFE,{"F1_DOC"		,VVF->VVF_NUMNFI,Nil})
aAdd(aCabNFE,{"F1_SERIE"	,VVF->VVF_SERNFI,Nil})
aAdd(aCabNFE,{"F1_FORNECE"	,VVF->VVF_CODFOR,Nil})
aAdd(aCabNFE,{"F1_LOJA" 	,VVF->VVF_LOJA  ,Nil})
aAdd(aCabNFE,{"F1_TIPO"		,SF1->F1_TIPO   ,Nil})
aAdd(aCabNFE,{"F1_FORMUL"	,SF1->F1_FORMUL ,Nil})
aAdd(aCabNFE,{"F1_EMISSAO"	,SF1->F1_EMISSAO,Nil})
aAdd(aCabNFE,{"F1_ESPECIE"	,SF1->F1_ESPECIE,Nil})
aAdd(aCabNFE,{"F1_COND"		,SF1->F1_COND   ,Nil})
aAdd(aCabNFE,{"F1_EST"		,SF1->F1_EST    ,Nil})
If VVF->(FieldPos("VVF_TRANSP")) > 0
	If !Empty(VVF->VVF_TRANSP)
		aAdd(aCabNFE,{"F1_TRANSP"  ,VVF->VVF_TRANSP  ,Nil})
		aAdd(aCabNFE,{"F1_ESPECIE1",VVF->VVF_ESPEC1  ,Nil})
		aAdd(aCabNFE,{"F1_VOLUME1" ,VVF->VVF_VOLUM1  ,Nil})
		aAdd(aCabNFE,{"F1_ESPECIE2",VVF->VVF_ESPEC2  ,Nil})
		aAdd(aCabNFE,{"F1_VOLUME2" ,VVF->VVF_VOLUM2  ,Nil})
		aAdd(aCabNFE,{"F1_ESPECIE3",VVF->VVF_ESPEC3  ,Nil})
		aAdd(aCabNFE,{"F1_VOLUME3" ,VVF->VVF_VOLUM3  ,Nil})
		aAdd(aCabNFE,{"F1_ESPECIE4",VVF->VVF_ESPEC4  ,Nil})
		aAdd(aCabNFE,{"F1_VOLUME4" ,VVF->VVF_VOLUM4  ,Nil})
	EndIf
EndIf
//
lMsErroAuto := .f.
MSExecAuto({|x,y,z|Mata103(x,y,z)},aCabNFE,aIteNFE,5)
//
If lMsErroAuto
	DisarmTransaction() 
	Return .f.
EndIf
//
cTipoDP := Left("DP"+space(10),TamSX3("E2_TIPO")[1])
// Ponto de Entrada p/ excluir outros titulos
If ExistBlock("VM000EXC")
	ExecBlock("VM000EXC",.f.,.f.)
EndIf
//
DBSelectArea("SE2")
DBSetOrder(6)
DBSeek(cStrSE2)
//
while !eof() .and.	cStrSE2 == SE2->E2_FILIAL+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM
	// JANELA DE ABORTO
	If VX000ABORT()
		Return .f.
	EndIf
	DBSelectArea("SE2")
	//
	aVetDesp := {}
	aAdd(aVetDesp,{"E2_PREFIXO"  ,SE2->E2_PREFIXO	,Nil})
	aAdd(aVetDesp,{"E2_NUM"      ,SE2->E2_NUM    	,Nil})
	aAdd(aVetDesp,{"E2_TIPO"     ,SE2->E2_TIPO		,Nil})
	aAdd(aVetDesp,{"E2_NATUREZ"  ,SE2->E2_NATUREZ	,Nil})
	aAdd(aVetDesp,{"E2_PARCELA"  ,SE2->E2_PARCELA	,Nil})
	aAdd(aVetDesp,{"E2_FORNECE"  ,SE2->E2_FORNECE	,Nil})
	aAdd(aVetDesp,{"E2_LOJA"     ,SE2->E2_LOJA		,Nil})
	aAdd(aVetDesp,{"E2_EMISSAO"  ,SE2->E2_EMISSAO	,Nil})
	aAdd(aVetDesp,{"E2_VENCTO"   ,SE2->E2_VENCTO	,Nil})
	aAdd(aVetDesp,{"E2_VALOR"    ,SE2->E2_VALOR		,Nil})
	aAdd(aVetDesp,{"E2_VLCRUZ"   ,SE2->E2_VLCRUZ	,Nil})
	//
	pergunte("FIN050",.F.)
	lMsErroAuto := .f.
	MSExecAuto({|x,y,z| FINA050(x,y,z)},aVetDesp,,5)
	If lMsErroAuto
		DisarmTransaction()
		Return .f.
	EndIf
	dbSelectArea("SE2")
	dbskip()
enddo
//
If VVG->(FieldPos("VVG_NUMPED"))>0
	dbSelectArea("VVG")
	dbSetOrder(1)
	dbGotop()
	If dbSeek(xFilial("VVG")+VVF->VVF_TRACPA)
		While !EOF() .and. VVG->VVG_FILIAL == VVF->VVF_FILIAL .and. VVG->VVG_TRACPA == VVF->VVF_TRACPA
			cNumPed := VVG->VVG_NUMPED
			cItPed	:= VVG->VVG_ITPED
			if !Empty(cNumPed)
				//verifica se existe o pedido
				dbSelectArea("SC7")
				dbSetOrder(1)
				If dbSeek(xFilial("SC7")+cNumPed+cItPed)
					// Grava os dados na tabela SC7
					RecLock("SC7",.F.)
					//Se o pedido estiver encerrado, reabre o pedido
					If SC7->C7_QUANT == SC7->C7_QUJE
						SC7->C7_ENCER := "" //Reabre o pedido
					EndIf
					//
					If SC7->C7_QUJE > 0
						SC7->C7_QUJE := SC7->C7_QUJE - 1     //Sempre subtraio um pq no VVG cada item eh um registro
					EndIf
					MsUnLock()
				EndIf
			endif
			dbSelectArea("VVG")
			DbSkip()
		Enddo
	EndIf
endif
//
dbSelectArea("VVF")
WriteSX2("VVF")
RecLock("VVF",.f.)
VVF->VVF_SITNFI := "0"
MsUnlock()
//
if cX0OpeMov $ "5/7/8" // DEVOLUCAO/ RETORNO DE REMESSA/ RETORNO DE CONSIGNADO
	// ATUALIZA O STATUS DA NF DE "DEVOLVIDA" PARA "VALIDA"
	DBSelectArea("VV0")
	DBSetOrder(4)
	if DBSeek(xFilial("VV0")+cChaveOri)
		reclock("VV0",.f.)
		VV0->VV0_SITNFI := "1"
		msunlock()
	endif
endif

// ATUALIZA STATUS DE IMOBILIZACAO DO VEICULO    
dbSelectArea("VVG")
dbSetOrder(1)
dbGotop()
If dbSeek(xFilial("VVG")+VVF->VVF_TRACPA)
	While !EOF() .and. VVG->VVG_FILIAL == VVF->VVF_FILIAL .and. VVG->VVG_TRACPA == VVF->VVF_TRACPA
	
		nRecSF4 := FM_SQL("SELECT SF4.R_E_C_N_O_ FROM "+RetSqlName("SF4")+" SF4 WHERE  SF4.F4_FILIAL='"+xFilial("SF4")+"' AND  SF4.F4_CODIGO='"+VVG->VVG_CODTES+"' AND SF4.D_E_L_E_T_=' '")
		nRecVV1 := FM_SQL("SELECT VV1.R_E_C_N_O_ FROM "+RetSqlName("VV1")+" VV1 WHERE VV1.VV1_FILIAL='"+xFilial("VV1")+"' AND VV1.VV1_CHASSI='"+VVG->VVG_CHASSI+"' AND VV1.D_E_L_E_T_=' '")
		SF4->(DbGoTo(nRecSF4))
		VV1->(DbGoTo(nRecVV1))
		If ( Alltrim(SF4->F4_CF) == "1551" .or. SF4->F4_OPEMOV == "07" ) .and. VV1->VV1_IMOBI == "1"  
			DbSelectArea("VV1")
			RecLock("VV1",.f.)		
			VV1->VV1_IMOBI := "0" // Cancela Imobilização
			MsUnlock()
		Endif

		DbSelectArea("VVG")
		DbSkip()
		
	Enddo

Endif

// ###############################################
// # FINAL DA TRANSACAO                          #
// ###############################################
End Transaction
// ###############################################
// # ATUALIZA O STATUS DO VEICULO                #
// ###############################################
For nCntFor = 1 to len(acols)
	n = nCntFor
	// pula registros deletados
	If aCols[nCntFor,len(aHeader)+1]
		loop
	EndIf
	// ALTERA STATUS DOS VEICULOS
	FGX_AMOVVEI(xFilial("VV1"),aCols[nCntFor,FG_POSVAR("VVG_CHASSI")])
	If FindFunction("VXX04REVJ1")
		VXX04REVJ1(aCols[nCntFor,FG_POSVAR("VVG_CHASSI")],"","0")//realiza o cancelamento da reserva do veiculo
	EndIf
Next
//
dbSelectArea("VVF")
//
if lMostraMsg .and. !lMsErroAuto
	FMX_TELAINF( "1" , { { Alltrim(VVF->VVF_SERNFI) , Alltrim(VVF->VVF_NUMNFI) , STR0067 } } ) // "CANCELADO"
endif
//
Return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000DLIN   | Autor |  Luis Delorme         | Data | 27/01/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Atualiza informacoes quando a linha da acols e deletada      |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000DLIN(lValidVV1)
Default lValidVV1 := .t.
If lValidVV1
	If !Empty(aCols[n,FG_POSVAR("VVG_CHAINT")])
		VV1->(DbSetOrder(1))
		If VV1->(DbSeek(xFilial("VV1")+aCols[n,FG_POSVAR("VVG_CHAINT")]))
			If VV1->VV1_GRASEV == "6" // '6' = SEM CHASSI
				Return()
			EndIf
		EndIf
	EndIf
EndIf
//
If aCols[n,Len(aCols[n])]
	aCols[n,Len(aCols[n])] := .f.
Else
	aCols[n,Len(aCols[n])] := .t.
EndIf
//
MaFisDel(n,aCols[n,Len(aCols[n])])
//
VX000FIELDOK()
//
oGetDados:obrowse:SetFocus()
//
Return()
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000KEYF4  | Autor |  Luis Delorme         | Data | 27/01/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Chamada da tecla de atalho <F4>. Executa comandos dependen-  |##
##|Descri‡„o | do do campo selecionado ( ReadVar() ).                       |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000KEYF4()
//
If ReadVar() == "M->VVG_CHASSI"
	DBSelectArea("VV1")
	DBSetOrder(2)
	If DBSeek(xFilial("VV1")+M->VVG_CHASSI)
		VXA010A("VV1",RecNo(),3)
	EndIf
EndIf
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000ABORT  | Autor |  Luis Delorme         | Data | 27/01/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Janela de aborto. Podera ser chamada apenas dentro de tran-  |##
##|          | sacoes. Exibe uma mensagem e seta o lMsErroAuto para .t.     |##
##|          | caso o usuario tenha optado por abortar a operacao           |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000ABORT()
//
If lAbortPrint
	//"Tem certeza que deseja abortar esta operacao ?", STR0017
	If MsgYesNo(STR0068,STR0017)//Tem certeza que deseja abortar esta operacao ?","Atencao
		Help("  ",1,"M160PROABO")
		DisarmTransaction()
		lMSErroAuto := .t.
		Return .t.
	Else
		lAbortPrint := .F.
	EndIf
EndIf
//
Return .f.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000BRWNOME| Autor |  Luis Delorme         | Data | 27/01/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Browse do Nome do Cliente/Fornecedor - Depependendo do tipo  |##
##|          | de operacao a funcao retorna o cliente ou o fornecedor.      |##
##|          | As operacoes de remessa, consignacao e devolucao tomam o     |##
##|          | cliente ao inves do fornecedor. As demais utilizam o forne-  |##
##|          | cedor (padrao).                                              |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000BRWNOME()
Local cAlias := Alias()
Local nRecSA1 := SA1->(RecNo())
Local nRecSA2 := SA2->(RecNo())
Local cNome
Local cTipoCliVVF := " "
//
if VVF->(FieldPos("VVF_TIPO")) >= 0
	if VVF->VVF_TIPO $ "DB"
		cTipoCliVVF := "C"
	endif
endif    
if VVF->(FieldPos("VVF_CLIFOR")) >= 0 
	if !Empty(VVF->VVF_CLIFOR)
		If VVF->VVF_CLIFOR == "C"
			DBSelectArea("SA1")
			DBSetOrder(1)
			DBSeek(xFilial("SA1")+VVF->VVF_CODFOR+VVF->VVF_LOJA)
			cNome :=  SA1->A1_NREDUZ
		Else
			DBSelectArea("SA2")
			DBSetOrder(1)
			DBSeek(xFilial("SA2")+VVF->VVF_CODFOR+VVF->VVF_LOJA)
			cNome :=  SA2->A2_NREDUZ
		EndIf 
	Else
		cNome	:= ""
	Endif	
Else
	If VVF->VVF_OPEMOV $ "245" .or. cTipoCliVVF == "C"
		DBSelectArea("SA1")
		DBSetOrder(1)
		DBSeek(xFilial("SA1")+VVF->VVF_CODFOR+VVF->VVF_LOJA)
		cNome :=  SA1->A1_NREDUZ
	Else
		DBSelectArea("SA2")
		DBSetOrder(1)
		DBSeek(xFilial("SA2")+VVF->VVF_CODFOR+VVF->VVF_LOJA)
		cNome :=  SA2->A2_NREDUZ
	EndIf
Endif
//
SA1->(DBGoTo(nRecSA1))
SA1->(DBGoTo(nRecSA2))
//
DBSelectArea(cAlias)
//
Return cNome
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000BRWNOME| Autor |  Luis Delorme         | Data | 27/01/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Browse do Nome do Cliente/Fornecedor - Depependendo do tipo  |##
##|          | de operacao a funcao retorna o cliente ou o fornecedor.      |##
##|          | As operacoes de remessa, consignacao e devolucao tomam o     |##
##|          | cliente ao inves do fornecedor. As demais utilizam o forne-  |##
##|          | cedor (padrao).                                              |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000ATUF1()
Local nCntFor
//
if MaFisFound('NF')
	nAnt := n
	for nCntFor := 1 to Len(aCols)
		// pula itens deletados
		if !aCols[nCntFor,Len(aCols[nCntFor])] .and. !Empty(aCols[nCntFor,FG_POSVAR("VVG_CHASSI")])
			n := nCntFor
			MaFisRef("IT_DESPESA","VVG00",M->VVF_DESACE/Len(aCols))
		endif
	next
	n := nAnt
	MaFisAlt("NF_DESPESA",M->VVF_DESACE)
	for nCntFor := 1 to Len(aOrc)
		aOrc[nCntFor,3] := &(aOrc[nCntFor,1])
	next
	for nCntFor := 1 to Len(aCols)
		// pula itens deletados
		if !aCols[nCntFor,Len(aCols[nCntFor])] .and. !Empty(aCols[nCntFor,FG_POSVAR("VVG_CHASSI")])
			M->VVG_DESACE :=  MaFisRet(nCntFor,"IT_DESPESA")
			aCols[nCntFor,FG_POSVAR("VVG_DESACE")] := M->VVG_DESACE
		endif
	next
	If !lVX000Auto
		oGetDados:oBrowse:refresh()
		olBox:nAt := 1
		olBox:SetArray(aOrc)
		olBox:bLine := { || { aOrc[olBox:nAt,2],;
		FG_AlinVlrs(Transform(aOrc[olBox:nAt,3],"@E 999,999,999.99")) }}
		olBox:SetFocus()
		olBox:Refresh()
	endif
endif

return .t.
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000BRWNOME| Autor |  Luis Delorme         | Data | 27/01/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Browse do Nome do Cliente/Fornecedor - Dependendo do tipo    |##
##|          | de operacao a funcao retorna o cliente ou o fornecedor.      |##
##|          | As operacoes de remessa, consignacao e devolucao tomam o     |##
##|          | cliente ao inves do fornecedor. As demais utilizam o forne-  |##
##|          | cedor (padrao).                                              |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000CPCPR()

Local aParamBox := {}
Local aRet := {}
Local nCntFor,nCntFor2,nCntFor3
//
if Empty(M->VVF_CODFOR)
	MsgInfo(STR0085,STR0017) // "Preencha o Cabeçalho da Nota Fiscal."
	return
endif
//
DBSelectArea("SC7")
DBSetOrder(1)
aAdd(aParamBox,{1,STR0086,Space(6),"","SC7->(DBSeek(xFilial('SC7')+MV_PAR01))","SC7","",0,.F.})

If !(ParamBox(aParamBox,STR0087,@aRet))
	return .f.
endif
//
if SC7->C7_FORNECE + SC7->C7_LOJA != M->VVF_CODFOR+M->VVF_LOJA
	MsgStop(STR0088+Alltrim(SC7->C7_FORNECE)+"-"+Alltrim(SC7->C7_LOJA)+")",STR0017)
	return .f.
endif
//
cQryAl002 := GetNextAlias()
cQuery := "SELECT * FROM "+RetSqlName("VV1")
cQuery += " WHERE VV1_FILIAL ='"+xFilial("VV1")+"' AND "
cQuery += "VV1_NUMPED ='"+SC7->C7_NUM+"' AND "
cQuery += " D_E_L_E_T_=' '"
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryAl002, .F., .T. )
//
lPrimLinha := .t.
DBSelectArea("SC7")
lVX000Auto := .t.
while !(cQryAl002)->(eof())
	DBSelectArea("SC7")
	DBSetOrder(1)
	DBSeek(xFilial("SC7")+(cQryAl002)->(VV1_NUMPED)+(cQryAl002)->(VV1_ITPED))
	//
	if (SC7->C7_QUANT - SC7->C7_QUJE) < 1
		(cQryAl002)->(DBSkip())
		loop
	endif
	//
	if Empty(SC7->C7_TES)
		MsgStop(STR0089+SC7->C7_ITEM+".",STR0017)
		(cQryAl002)->(DBSkip())
		loop
	endif
	//
	M->VVF_FORPAG := SC7->C7_COND
	// verifica se o item já foi lancado no orcamento
	lAchouUm := .f.
	for nCntFor2 := 1 to Len(aCols)
		// pula itens deletados
		if !aCols[nCntFor2,Len(aCols[nCntFor2])]
			// se o item já foi lançado no orçamento deve-se apenas alterar a quantidade
			if (cQryAl002)->(VV1_CHASSI) == aCols[nCntFor2,FG_POSVAR("VVG_CHASSI","aHeader")]
				// salva valores da acols para restauração
				if Type("nAt") == "U"
					nAt := 1
				endif
				nAtual := nAt
				nAt := nCntFor2
				n := nCntFor2
				// monta as variáveis de memória
				For nCntFor3:=1 to Len(aHeader)
					&("M->"+aHeader[nCntFor3,2]) := aCols[nAt,nCntFor3]
				next
				// atualiza
				M->VVG_VALUNI :=  SC7->C7_PRECO
				MaFisRef("IT_PRCUNI","VVG00",M->VVG_VALUNI)
				MaFisRef("IT_VALMERC","VVG00",M->VVG_VALUNI)
				aCols[n,FG_POSVAR("VVG_VALUNI")] := M->VVG_VALUNI
				M->VVG_VALDES := SC7->C7_DESC1 + SC7->C7_DESC2 + SC7->C7_DESC3
				MaFisRef("IT_DESCONTO","VVG00",M->VVG_VALDES)
				aCols[n,FG_POSVAR("VVG_VALDES")] := M->VVG_VALDES
				M->VVG_NUMPED := (cQryAl002)->(VV1_NUMPED)
				aCols[n,FG_POSVAR("VVG_NUMPED")] := M->VVG_NUMPED
				M->VVG_ITPED := (cQryAl002)->(VV1_ITPED)
				aCols[n,FG_POSVAR("VVG_ITPED")] := M->VVG_ITPED
				// restaura a posição anterior da acols
				nAt := nAtual
				n := nAtual
				lAchouUm := .t.
				exit
			endif
		endif
	next
	// se o item sofreu alteração de quantidade (já lançado) faz o loop
	if lAchouUm
		(cQryAl002)->(DBSkip())
		loop
	endif
	if !lPrimLinha
		// adiciona a linha com os valores default
		AADD(aCols,Array(nUsadoV+1))
		aCols[Len(aCols),nUsadoV+1] := .F.
		For nCntFor2:=1 to nUsadoV
			aCols[Len(aCols),nCntFor2] := CriaVar(aHeader[nCntFor2,2])
		Next
		nAt := Len(aCols)
		n := Len(aCols)
	endif
	// monta o vetor com os itens necessários
	aVetCmp := {}
	aAdd(aVetCmp,{"VVG_CHASSI",(cQryAl002)->(VV1_CHASSI),M->VVG_CHASSI} )
	aAdd(aVetCmp,{"VVG_NUMPED",(cQryAl002)->(VV1_NUMPED),M->VVG_NUMPED} )
	aAdd(aVetCmp,{"VVG_ITPED",(cQryAl002)->(VV1_ITPED),M->VVG_ITPED} )
	aAdd(aVetCmp,{"VVG_CODTES",SC7->C7_TES,M->VVG_CODTES} )
	aAdd(aVetCmp,{"VVG_CONTA",SC7->C7_CONTA,M->VVG_CONTA} )
	aAdd(aVetCmp,{"VVG_CENCUS",SC7->C7_CC,M->VVG_CENCUS} )
	RegToMemory("VVG",.t.)
	// faz o laço para cada item, preenchendo os valores e chamando o FieldOk
	for nCntFor2 := 1 to Len(aVetCmp)
		DBSelectArea("SX3")
		DBSetOrder(2)
		DBSeek(aVetCmp[nCntFor2,1])
		&("M->"+aVetCmp[nCntFor2,1] ) := aVetCmp[nCntFor2,2]
		__ReadVar := "M->"+aVetCmp[nCntFor2,1]
		nAt := Len(aCols)
		n := Len(aCols)
		lRolou := &(SX3->X3_VALID)
		if lRolou == NIL
			lRolou := .t.
		endif
		aCols[n,FG_POSVAR(aVetCmp[nCntFor2,1])]:= aVetCmp[nCntFor2,2]
		lRolou := lRolou .and. VX000FIELDOK()
		if !lRolou
			// se o fieldok retornar falso deve-se restaurar a linha anterior (primeira linha) ou exluir a linha (demais linhas)
			if !lPrimLinha
				aSize(aCols,Len(aCols)-1)
				For nCntFor3:=1 to Len(aHeader)
					&("M->"+aHeader[nCntFor3,2]) := aCols[Len(aCols),nCntFor3]
				next
			else
				M->VVG_CHASSI := aVetCmp[1,3]
				M->VVG_NUMPED := aVetCmp[2,3]
				M->VVG_ITPED := aVetCmp[3,3]
				M->VVG_CODTES := aVetCmp[4,3]
				M->VVG_CONTA := aVetCmp[5,3]
				M->VVG_CENCUS := aVetCmp[6,3]
				VX000VLDENC()
			endif
			nAt := Len(aCols)
			exit
		endif
	next
	if lRolou
		lPrimLinha := .f.
	endif
	
	nAt := Len(aCols)
	n := nAt
	oGetDados:oBrowse:refresh()
	(cQryAl002)->(DBSkip())
enddo
(cQryAl002)->(dbCloseArea())
//
lVX000Auto := .f.
return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |  VX000RB1  | Autor |  Luis Delorme         | Data | 12/11/10 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Funcao para trigeer do tes inteligente (ver sx7)             |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000RB1()
SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1") + Left(GetMv("MV_GRUVEI")+Space(10),TamSX3("B1_GRUPO")[1])+"_"+M->VVG_CHAINT))
return SB1->B1_COD

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VXVlChvNfe  | Autor |  Manoel               | Data | 01/08/12 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Funcao para chamada da a103ConsNfeSef()                      |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VXVlChvNfe(cPar01,cPar02)

Local lRet := .f.
Local lSlv103Auto

Private cFormul  := ""
Private cEspecie := ""

If cPar01 == "0" // Formulario Proprio = Nao
	cFormul := "N"
Endif
cEspecie := cPar02 // Especie da NF

//lSlv103Auto	:= IIF(l103Auto==NIL,.f.,l103Auto)
lSlv103Auto	:= IIF(Type("l103Auto")=="U",.f.,l103Auto)
l103Auto := .f.
lRet := a103ConsNfeSef()
l103Auto := lSlv103Auto


Return lRet

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    |VX000VLD    | Autor |  Luis Delorme         | Data | 30/01/13 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Função de Validação para compatibilidade com VM000VLD        |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function VX000VLD()

If FM_PILHA("VEIVM006")
	if ReadVar() == "M->VVF_CODFOR"
		return FG_Seek("SA2","M->VVF_CODFOR",1,.f.) .and. FS_INIIMP(M->VVF_CODFOR,M->VVF_LOJA)
	endif
	if ReadVar() == "M->VVF_LOJA"
		return FG_Seek("SA2","M->VVF_CODFOR+M->VVF_LOJA",1,.f.,"VVF_NOMFOR","A2_NREDUZ").and.FS_INIIMP(M->VVF_CODFOR,M->VVF_LOJA)
	endif
	if ReadVar() == "M->VVF_FORPAG"
		return Empty(M->VVF_FORPAG).or.FG_Seek("SE4","M->VVF_FORPAG",1,.f.,"VVF_DESFPG","E4_DESCRI") .and. FS_FPGAUTO()
	endif
	if ReadVar() == "M->VVF_TESFRE"
		return FG_Seek("SF4","M->VVF_TESFRE",1,.f.) .and. FMX_TESTIP(M->VVF_TESFRE) == "E" 
	end
	if ReadVar() == "M->VVF_VALMOV"
		return Positivo() .and. FG_AtrVal("VVF_VBAICM","M->VVF_VALMOV") .and. FG_AtrVal("VVF_TOTICM","M->VVF_VBAICM*(M->VVF_ALIICM/100)")
	endif
	if ReadVar() == "M->VVF_TOTSEG"
		return Positivo()
	endif
	if ReadVar() == "M->VVF_TOTFRE"
		return Positivo()
	endif
	if ReadVar() == "M->VVF_DESACE"
		return Positivo()
	endif
	if ReadVar() == "M->VVF_VBAIPI"
		return Positivo()
	endif
	if ReadVar() == "M->VVF_ALIIPI"
		return Positivo()
	endif
	if ReadVar() == "M->VVF_VALIPI"
		return Positivo()
	endif
	if ReadVar() == "M->VVF_VBAICM"
		return Positivo() .and. FG_AtrVal("VVF_TOTICM","M->VVF_VBAICM*(M->VVF_ALIICM/100)")
	endif
	if ReadVar() == "M->VVF_ALIICM"
		return Positivo() .and. FG_AtrVal("VVF_TOTICM","M->VVF_VBAICM*(M->VVF_ALIICM/100)")
	endif
	if ReadVar() == "M->VVF_TOTICM"
		return Positivo()
	endif
	if ReadVar() == "M->VVF_ICMRET"
		return Positivo()
	endif
	if ReadVar() == "M->VVF_CODBCO"
		return Vazio() .or. FG_StrZero("M->VVF_CODBCO",3,.f.) .and. FG_Seek("SA6","M->VVF_CODBCO",1,.f.,"VVF_CODAGE","A6_AGENCIA")
	endif
Endif

return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³ VX000Help    ºAutor  ³Thiago           º Data ³  20/02/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.    ³ Função para exibir os Helps do campo VVF_CHVNFE ao finalizarº±±
±±            o documento de entrada                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso      ³                                               		      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VX000Help(cFormul,cEspecie)

Local lDigChv := GetNewPar("MV_DCHVNFE",.F.)
Local lRetorno 	  := .T.
cFormul := Iif(cFormul == "1","S","N")

DbselectArea("SX3")
DbSetOrder(2)

If lDigChv
	If VVF->(FieldPos("VVF_CHVNFE"))>0
		If (cFormul == "N" .and. AllTrim(cEspecie) == "SPED") .or. (cFormul == "N" .and. AllTrim(cEspecie) == "CTE")
			If Empty(M->VVF_CHVNFE)
				Help(" ",1,"DCHVNFE")
				lRetorno := .F.
			EndIf
		EndIf
	EndIf
EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VX000CLIFORºAutor  ³Thiago              º Data ³  10/04/15  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao do campo VVF_CLIFOR.							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ 11                                              		      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VX000CLIFOR() 

If !(FM_PILHA("VEIXA006")) .and. !(FM_PILHA("VEIXA007"))  .and. !(FM_PILHA("VEIXA008")) .and. !(FM_PILHA("VEIXA002")) .and. !(FM_PILHA("VEIXA004")) .and. !(FM_PILHA("VEIXA040")) .and. !(FM_PILHA("VEIVM006"))
	If ReadVar() == "M->VVF_CLIFOR"
		If !Empty(M->VVF_CLIFOR)
			cCliForA := M->VVF_CLIFOR
		Endif
	Endif
	
	if cCliForA == "C" //cOpeMov $ "35" .and. cCliForA == "C"
		oSayE34:lVisible := .f.
		oSayE21:lVisible := .t.
		oGetE21:cf3 := "SA1"
	Else
		oSayE21:lVisible := .f.
		oSayE34:lVisible := .t.
		oGetE21:cf3 := "SA2"
	Endif        
Endif
Return(.t.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VX000RDVForºAutor  ³Thiago/Manoel         Data ³  12/06/15  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Força o ReadVar quando chamada pelo IMPXML					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ 	                                              		     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VX000RDVFOR()

If lImpXML
	// Faz o get Automático do Fornecedor/Loja e Nota Fiscal e Série quando utilizado o IMPXMLV
	__ReadVar := "M->VVF_CODFOR"
	VX000VLDENC()
	__ReadVar := "M->VVF_NUMNFI"
	VX000VLDENC()
	__ReadVar := "M->VVF_SERNFI"
	VX000VLDENC()
	__ReadVar := "M->VVF_FORPAG"
	VX000VLDENC()

	DBSelectArea("SB1")
	DBSetOrder(7)
	DBSeek(xFilial("SB1")+cGruVei+VV1->VV1_CHAINT)
	// SETA VARIAVEL FISCAL
	MaFisRef("IT_PRODUTO","VVG00",SB1->B1_COD)
	MaFisRef("IT_PRCUNI","VVG00",M->VVG_VALUNI)
	MaFisRef("IT_VALMERC","VVG00",M->VVG_VALUNI)
	MaFisRef("IT_TES","VVG00",M->VVG_CODTES)

	// Faz o get Automático dos campos da GetDados quando utilizado o IMPXMLV
	__ReadVar := "M->VVG_CHASSI"
	VX000FIELDOK()

Endif

return .t.
