#INCLUDE "acaa990.ch"
#INCLUDE "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ ACAA990  ณ Autor ณ Alessandro Eric       ณ Data ณ 14/03/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Manutencao dos alunos selecionados.                        ณฑฑ
ฑฑณ          ณ Permitir a inclusao manual de um aluno na prova simulada.  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACAA990                                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAGE - Gestao Educacional                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRobson Alvesณ09/06/05ณ  -   ณ Verificar os apontamentos dos alunos no  ณฑฑ
ฑฑณ            ณ        ณ  -   ณmomento do apontamento de falta.          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function acaa990()
Private aSize     := MsAdvSize(,.F.,430)
Private cCadastro := STR0001 //"Manuten็ใo de Alunos Selecionados para o Simulado"

Private aPosObj   := {} 
Private aObjects  := {} 

Private aRotina := { {STR0002,"AxPesqui",0,1} ,; //"Pesquisar"
             {STR0003,"A990Altera",0,2} ,; //"Visualizar"
             {STR0004,"A990Altera",0,4} ,; //"Alterar"
             {STR0005,"A990Altera",0,5} ,; //"Excluir"
             {STR0006,"A990TRANSF",0,5}} //"Transferir"

Private cDelFunc := ".T."

Private cString := "JED"
Private aSizeAut := MsAdvSize()

Aadd(aObjects, { 100,  70, .T., .F. } )
Aadd(aObjects, { 100, 100, .T., .T. } )

aInfo   := { aSizeAut[1], aSizeAut[2], aSizeAut[3], aSizeAut[4], 3, 3 }
aPosObj := MsObjSize(aInfo, aObjects)
DbSelectArea("JDA")
dbSelectArea("JED")
dbSetOrder(1)

dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA990Alteraบ Autor ณ Alessandro Eric    บ Data ณ  14/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Exibe a tela para alteracao dos alunos e apontamento de    บฑฑ
ฑฑบ          ณ notas no simulado.                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณ A990Altera                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบUso       ณ GE                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function A990Altera (calias, nReg, nOpc)
Local aArea  := GetArea()
Local nOpca  := 0
Local nExibe := 0
Local nA     := 0
Local i      := 0
Local oDlg
Local oGetd
Local cChave
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Campos que devem ser mostrados na Enchoice. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local aCpoEnch := { "JEC_CODSIM", "JEC_PROVA", "JEC_DATA", "JEC_CURVIG", "JEC_DCURVI", "JEC_PERLET", "JEC_HABILI", "JEC_DHABIL", "JEC_TURMA", "JEC_CODGAB", "JEC_DESGAB", "JEC_CODAVA", "JEC_DESAVA", "JEC_CODATI", "JEC_DESATI", "JEC_CODIS", "JEC_DESDIS" }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Campos p/ criacao de variaveis de memoria.  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local cCpoVar := "JEC_CODSIM|JEC_PROVA|JEC_DATA|JEC_CURVIG|JEC_PERLET|JEC_HABILI|JEC_TURMA|JEC_CODGAB|JEC_CODAVA|JEC_CODATI|JEC_CODIS"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Campos p/ alteracao da Enchoice.            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local aAltera := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Definicao de variaveis Privates.  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private aTela[0][0]
Private aGets[0]
Private aHeader     := {}
Private aCols       := {}
Private nUsado      := 0
cAlias := "JEC"


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Rotina para geracao de variaveis de memoria.       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AcaMemory(cAlias,cCpoVar)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Gera o aHeader para os campos da GetDados. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
MsSeek("JED")

While !Eof() .And. SX3->X3_ARQUIVO == "JED"

	If X3Uso(X3_USADO) .And. cNivel >= SX3->X3_NIVEL  .AND. ! allTrim(SX3->X3_CAMPO) $ "JED_CODSIM,JED_DESSIM,JED_NUMPRO"
		nUsado := nUsado + 1

		Aadd(aHeader, { alltrim( X3Titulo() ),;
							SX3->X3_CAMPO,;
							SX3->X3_PICTURE,;
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL,;
							SX3->X3_VALID,;
							SX3->X3_USADO,;
							SX3->X3_TIPO,;
							SX3->X3_ARQUIVO,;
							SX3->X3_CONTEXT } )
	EndIf

	dbSelectArea("SX3")
	dbSkip()
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Coloca os dados da Enchoice.                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	DbSelectArea("JBQ")
	DbSelectArea("JEC")
	DbSetOrder(1)
	DbSeek(xFilial("JEC")+JED->JED_CODSIM+JED->JED_NUMPRO)
	If !Eof()
		if !SoftLock("JEC") // bloqueia o registro nas rotinas de alteracao e exclusao
			Return
		endif	
		M->JEC_CODSIM := JEC->JEC_CODSIM
		M->JEC_PROVA  := JEC->JEC_PROVA
		M->JEC_DATA   := JEC->JEC_DATA
		M->JEC_CURVIG := JEC->JEC_CURVIG
		M->JEC_DCURVI := Posicione("JAH",1,xFilial("JAH")+JEC->JEC_CURVIG,"JAH_DESC")
		M->JEC_PERLET := JEC->JEC_PERLET
		M->JEC_HABILI := JEC->JEC_HABILI
		M->JEC_DHABIL := Posicione("JDK",1,xFilial("JDK")+JEC->JEC_HABILI,"JDK_DESC")
		M->JEC_TURMA  := JEC->JEC_TURMA
		M->JEC_CODGAB := JEC->JEC_CODGAB
		M->JEC_DESGAB := Posicione("JE9",1,xFilial("JE9")+JEC->JEC_CODGAB,"JE9_DESGAB")
		M->JEC_CODAVA := JEC->JEC_CODAVA
		M->JEC_DESAVA := Posicione("JBQ",3,xFilial("JBQ")+JEC->(JEC_CURVIG+JEC_PERLET+JEC_HABILI+JEC_CODAVA),"JBQ_DESC")
		M->JEC_CODATI := JEC->JEC_CODATI
		M->JEC_DESATI := if(Inclui,"",ACAA970INI("1"))
		M->JEC_CODDIS := JEC->JEC_CODDIS
		M->JEC_DESDIS := Posicione("JAE",1,xFilial("JAE")+JEC->JEC_CODDIS,"JAE_DESC")
		
	Endif
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Coloca os dados da GetDados.                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cChave := xFilial("JED")+JED->JED_CODSIM+JED->JED_NUMPRO
	DbSelectArea("JED")
	DbSetOrder(1)
	DbSeek(cChave)

	If EOF()
		AADD(aCols,Array(Len(aHeader)+1))
		For nA := 1 To Len(aHeader)
			aCols[1][nA] := CriaVar(aHeader[nA][2])
		Next nA
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Atribui .F. p/ a coluna que determina se a linha do aCols esta deletada.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aCols[1][nUsado + 1] := .F.		
	Endif
	i := 1
	While !EOF() .AND. JED->(JED_FILIAL+JED_CODSIM+JED_NUMPRO) == cChave
		AADD(aCols,Array(Len(aHeader)+1))
		For nA := 1 To Len(aHeader)
			aCols[i][nA] := CriaVar(aHeader[nA][2])
		Next nA
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Atribui .F. p/ a coluna que determina se a linha do aCols esta deletada.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aCols[i][nUsado + 1] := .F.		

		GdFieldPut("JED_NUMRA"  ,JED->JED_NUMRA  ,len(aCols))
		GdFieldPut("JED_NOMALU"   ,POSICIONE("JA2",1,xFilial("JA2")+JED->JED_NUMRA,"JA2_NOME"),len(aCols))
		GdFieldPut("JED_NOTA"   ,JED->JED_NOTA   ,len(aCols))
		GdFieldPut("JED_FALTA"  ,JED->JED_FALTA  ,len(aCols))
		GdFieldPut("JED_INSCRI" ,JED->JED_INSCRI ,len(aCols))
		dbSkip()
		i += 1
	End
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Dialog.                                                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	EnChoice( "JEC", nReg, nOpc,,,,aCpoEnch, aPosObj[1], aAltera, , , , , , , .T.)
                                                                                             //linha,      tudo
	oGetd	:= MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"ACAA990LOK","ACAA990LOK",,.T.,,,,,"ACAA990RA")

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, { ||If( oGetd:TudoOK(), ( nOpcA := 1, oDlg:End() ), nOpcA:=0 ) }, { || oDlg:End() })

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se o usuario confirmou a inclusao.                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpcA == 1 .AND. nOpc = 3
	Begin Transaction
		Acaa990Gra(nOpc)
	End Transaction
ElseIf nOpca == 0
	If __lSx8
		RollBackSX8()
	Endif
EndIf
If nOpcA == 1 .AND. nOpc = 4//excluir
	Begin Transaction
		Acaa990Gra(nOpc)
	End Transaction
EndIf

JEC->(MsUnlockAll())

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcaa990Graบ Autor ณ Alessandro Eric    บ Data ณ  14/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava informacoes da GetDados.                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณ Acaa990Gra(nOpc)                                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบUso       ณ GE                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function Acaa990Gra(nOpc)
Local i    := 0
Local nInd := 0
Local cDesInscri
Local cChave

If nOpc == 3 .OR. nOpc == 4
	Private nPosNumRA  := Ascan(aHeader,{|x| Alltrim(x[2]) == "JED_NUMRA" })
	Private nPosNota   := Ascan(aHeader,{|x| Alltrim(x[2]) == "JED_NOTA"  })
	Private nPosFalta  := Ascan(aHeader,{|x| Alltrim(x[2]) == "JED_FALTA" })
	Private nPosInscri := Ascan(aHeader,{|x| Alltrim(x[2]) == "JED_INSCRI"})
Endif

If nOpc == 3 //Alterar - gravar GetDados
	DbSelectArea("JED")
	DbSetOrder(1)
	For nInd:=1 To Len(aCols)

		If ( aCols[nInd][Len(aHeader)+1] )
			If MsSeek(xFilial("JED")+M->JEC_CODSIM+M->JEC_PROVA+ aCols[nInd][nPosNumRA])
				RecLock("JED",.F.)
				dbDelete()
				MsUnLock()
			EndIf
			DbSelectArea("JEE")
			DbSetOrder(2)
			cChave := xFilial("JEE") + GdFieldGet( "JED_NUMRA", nInd ) + M->JEC_CODSIM
					
			While ( MsSeek(cChave) )
				RecLock("JEE",.F.)
				dbDelete()
				MsUnLock()
				DbSkip()
			End

		Else
			If JED->( MsSeek(xFilial("JED")+M->JEC_CODSIM+M->JEC_PROVA+aCols[nInd][nPosNumRA]) )
				RecLock("JED",.F.)
			Else	
				RecLock("JED",.T.)
				JED->JED_FILIAL := xFilial("JED")
				JED->JED_CODSIM := M->JEC_CODSIM
				JED->JED_NUMPRO := M->JEC_PROVA
				JED->JED_NUMRA  := aCols[nInd][nPosNumRA]
				JED->JED_INSCRI := aCols[nInd][nPosInscri]
			EndIf
			If aCols[nInd][nPosFalta] = "1"
				JED->JED_NOTA  := 0
			Else
				JED->JED_NOTA  := aCols[nInd][nPosNota]
			Endif
			JED->JED_FALTA := aCols[nInd][nPosFalta]
			MsUnLock()
			If aCols[nInd][nPosFalta] == "1"
				DbSelectArea("JEE")
				DbSetOrder(1)
				cChave := xFilial("JEE")+M->JEC_CODSIM+M->JEC_PROVA+aCols[nInd][nPosNumRA]
				If MsSeek(cChave)
					While !Eof() .and. cChave == JEE_FILIAL+JEE_CODSIM+JEE_NUMPRO+JEE_NUMRA
						RecLock("JEE",.F.)
						dbDelete()
						MsUnLock()
						DbSkip()
					End
				Endif
				
			Endif
			
			DbSelectArea("JED")
	    EndIf
	Next nInd
Endif

If nOpc == 5
	dbSelectArea("JED")
	dbSetOrder(1)
	cChave := xFilial("JED")+cOriSimu+cOriProva+cNumRa
	If MsSeek(cChave)
		cDesInscri := JED->JED_INSCRI
		RecLock("JED",.F.)
		dbDelete()
		MsUnLock()
		DbSelectArea("JEE")
		DbSetOrder(1)
		cChave := xFilial("JEE")+cOriSimu+cOriProva+cNumRa
		If MsSeek(cChave)
			While !Eof() .and. JEE_FILIAL+JEE_CODSIM+JEE_NUMPRO+JEE_NUMRA ==cChave
				RecLock("JEE",.F.)
				dbDelete()
				MsUnLock()
				DbSkip()
			End		
		Endif
		RecLock("JED",.T.)
		JED->JED_FILIAL := xFilial("JED")
		JED->JED_CODSIM := cDesSimu
		JED->JED_NUMPRO := cDesProva
		JED->JED_NUMRA  := cNumRA
		JED->JED_INSCRI := cDesInscri
		JED->JED_FALTA := "2"
		MsUnLock()
		
	Endif

Endif
If nOpc == 4
	DbSelectArea("JED")
	DbSetOrder(1)
	For nInd:=1 To Len(aCols)
		cChave := xFilial("JED")+M->JEC_CODSIM+M->JEC_PROVA
		If MsSeek(cChave)
			While !Eof() .AND. cChave == JED_FILIAL+JED_CODSIM+JED_NUMPRO
				RecLock("JED",.F.)
				dbDelete()
				MsUnLock()
				DbSkip()
			End
		EndIf

		//-- Exclui os Apontamentos de Resultados.
		JEE->( dbSetOrder( 2 ) )
		JEE->( MsSeek( xFilial("JEE") + GdFieldGet( "JED_NUMRA", nInd ) + M->JEC_CODSIM ) )
		JEE->( DbEval( { ||	RecLock( "JEE", .F. ), DbDelete(), MsUnlock() },, { || 	!Eof() .And. JEE_FILIAL + JEE_NUMRA + JEE_CODSIM = xFilial("JEE") + GdFieldGet( "JED_NUMRA", nInd ) + M->JEC_CODSIM } ) )
	Next nInd
Endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA990LOKบ Autor ณ Alessandro Eric    บ Data ณ  14/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida a linha da GetDados.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณ Acaa990LOK                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบUso       ณ GE                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function ACAA990LOK
Local lRet := .T.
Local nInd
Local nIndA
Local nPosNumRA  := Ascan(aHeader,{|x| Alltrim(x[2]) == "JED_NUMRA" })

For nInd := 1 to len(aCols)
	For nIndA := nInd + 1 to Len(aCols)
		If !aCols[nInd][nUsado + 1]	
			if aCols[nInd][nPosNumRA] == aCols[nIndA][nPosNumRA] .AND. !aCols[nIndA][nUsado + 1]	
				lRet := .F.
			Endif
		Endif
	Next nIndA
Next nInd
If !lRet
	MsgAlert(STR0007) //"Aluno jแ cadastrado neste simulado"
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA990TRANSFบ Autor ณ Alessandro Eric    บ Data ณ  14/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Transfer๊ncia de aluno de simulado.                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณ A990TRANSF                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบUso       ณ GE                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function A990TRANSF(cAlias,nReg,nOpc)
Local oDlg
Local nOpca

Private cNumRA    := Space(TamSX3("JED_NUMRA")[1])
Private cNome     := Space(TamSx3("JED_NOMALU")[1])

Private cOriSimu  := Space(TamSx3("JED_CODSIM")[1])
Private cOriProva := Space(TamSX3("JED_NUMPRO")[1])
Private cOriCurVig:= Space(TamSx3("JEC_CURVIG")[1])
Private cOriPerLet:= Space(TamSx3("JEC_PERLET")[1])
Private cOriHabili:= Space(TamSx3("JEC_HABILI")[1])
Private cOriTurma := Space(TamSx3("JEC_TURMA" )[1])

Private cDesSimu  := Space(TamSx3("JED_CODSIM")[1])
Private cDesProva := Space(TamSX3("JED_NUMPRO")[1])
Private cDesCurVig:= Space(TamSx3("JEC_CURVIG")[1])
Private cDesPerLet:= Space(TamSx3("JEC_PERLET")[1])
Private cDesHabili:= Space(TamSx3("JEC_HABILI")[1])
Private cDesTurma := Space(TamSx3("JEC_TURMA" )[1])


DEFINE MSDIALOG oDlg FROM  36,1 TO 360,600 TITLE STR0008 PIXEL //"Transfer๊ncia"
                
cNumRA    := JED->JED_NUMRA
cOriSimu  := JED->JED_CODSIM
cOriProva := JED->JED_NUMPRO

@ 10,007 SAY STR0009 SIZE 38,8 OF oDlg PIXEL //"RA:"
@ 10,028 MSGET cNumRA SIZE 55,7 OF oDlg PIXEL WHEN .F.
                
@ 10,098 SAY STR0010 SIZE 38,8 OF oDlg PIXEL //"Nome:"
@ 10,128 MSGET Posicione( "JA2",1,xFilial("JA2") + JED->JED_NUMRA, "JA2_NOME" ) SIZE 100,7 OF oDlg PIXEL WHEN .F.

@ 25,002 TO 080,500 LABEL STR0011 OF oDlg PIXEL //"Origem"

@ 35,007 SAY STR0012 SIZE 38,8 OF oDlg PIXEL //"Simulado:"
@ 35,048 MSGET cOriSimu SIZE 20,7 OF oDlg PIXEL WHEN .F.
@ 35,108 MSGET POSICIONE("JEB",1,xFilial("JEB")+JED->JED_CODSIM,"JEB_DESSIM") SIZE 80,7 OF oDlg PIXEL WHEN .F.

@ 35,200 SAY STR0013 SIZE 38,8 OF oDlg PIXEL //"Prova:"
@ 35,240 MSGET cOriProva SIZE 15,7 OF oDlg PIXEL WHEN .F.

@ 50,007 SAY STR0014 SIZE 38,8 OF oDlg PIXEL //"Curso Vigente:"
@ 50,048 MSGET POSICIONE("JEC",1,xFilial("JEC")+JED->JED_CODSIM+JED->JED_NUMPRO ,"JEC_CURVIG" ) SIZE 50,7 OF oDlg PIXEL WHEN .F.
@ 50,108 MSGET POSICIONE("JAF",1,xFilial("JAF")+JEB->JEB_CURPAD,"JAF_DESC" ) SIZE 80,7 OF oDlg PIXEL WHEN .F.

@ 50,200 SAY STR0015 SIZE 38,8 OF oDlg PIXEL //"Perํodo Letivo"
@ 50,240 MSGET POSICIONE("JEC",1,xFilial("JEC")+JED->JED_CODSIM+JED->JED_NUMPRO ,"JEC_PERLET" ) SIZE 10,7 OF oDlg PIXEL WHEN .F.

@ 65,007 SAY STR0016 SIZE 38,8 OF oDlg PIXEL //"Habilita็ใo"
@ 65,048 MSGET POSICIONE("JEC",1,xFilial("JEC")+JED->JED_CODSIM+JED->JED_NUMPRO ,"JEC_HABILI" ) SIZE 20,7 OF oDlg PIXEL WHEN .F.
@ 65,108 MSGET POSICIONE("JDK",1,xFilial("JDK")+ POSICIONE("JEC",1,xFilial("JEC")+JED->JED_CODSIM+JED->JED_NUMPRO ,"JEC_HABILI" ), "JDK_DESC") SIZE 80,7 OF oDlg PIXEL WHEN .F.

@ 65,200 SAY STR0017 SIZE 38,8 OF oDlg PIXEL //"Turma"
@ 65,240 MSGET POSICIONE("JEC",1,xFilial("JEC")+JED->JED_CODSIM+JED->JED_NUMPRO ,"JEC_TURMA" )  SIZE 10,7 OF oDlg PIXEL WHEN .F.

@ 90,002 TO 145,500 LABEL STR0018 OF oDlg PIXEL //"Destino"

@ 100,007 SAY STR0019 SIZE 38,8 OF oDlg PIXEL //"Simulado"
@ 100,048 MSGET cDesSimu SIZE 20,7 OF oDlg PIXEL WHEN .T. F3 "JEC" VALID ExistCpo("JEC", cDesSimu)
@ 100,108 MSGET POSICIONE("JEB",1,xFilial("JEB")+cDesSimu,"JEB_DESSIM") SIZE 80,7 OF oDlg PIXEL WHEN .F.

@ 100,200 SAY STR0013 SIZE 38,8 OF oDlg PIXEL //"Prova:"
@ 100,240 MSGET cDesProva SIZE 15,7 OF oDlg PIXEL WHEN .T. Valid ACAA990PRO()

@ 115,007 SAY STR0014 SIZE 38,8 OF oDlg PIXEL //"Curso Vigente:"
@ 115,048 MSGET cDesCurVig SIZE 60,7 OF oDlg PIXEL WHEN .F. VALID ExistCpo("JAH",cDesCurVig)
@ 115,108 MSGET POSICIONE("JAH",1,xFilial("JAH")+cDesCurVig,"JAH_DESC" ) SIZE 80,7 OF oDlg PIXEL WHEN .F.

@ 115,200 SAY STR0020 SIZE 38,8 OF oDlg PIXEL //"Perํodo Letivo:"
@ 115,240 MSGET cDesPerLet SIZE 10,7 OF oDlg PIXEL WHEN .F.

@ 130,007 SAY STR0016 SIZE 38,8 OF oDlg PIXEL //"Habilita็ใo"
@ 130,048 MSGET cDesHabili SIZE 20,7 OF oDlg PIXEL WHEN .F. VALID ExistCpo("JDK",cDesHabili)
@ 130,108 MSGET POSICIONE("JDK",1,xFilial("JDK")+ cDesHabili, "JDK_DESC") SIZE 80,7 OF oDlg PIXEL WHEN .F.

@ 130,200 SAY STR0017 SIZE 38,8 OF oDlg PIXEL //"Turma"
@ 130,240 MSGET cDesTurma SIZE 10,7 OF oDlg PIXEL WHEN .F.

DEFINE SBUTTON FROM 150,170 TYPE 1 ACTION (nOpca := 1,oDlg:End()) ENABLE OF oDlg
	
DEFINE SBUTTON FROM 150,200 TYPE 2 ACTION (nOpca := 2,oDlg:End()) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED 

If nOpca == 1 .and. LastKey() # 27
	If JED->JED_CODSIM + JED->JED_NUMPRO == cDesSimu + cDesProva
		MsgInfo( STR0021 ) //"O simulado e a prova de destino sใo iguais ao simulado e prova de origem."
	ElseIf JEE->(MsSeek(xFilial("JEE")+cOriSimu+cOriProva+cNumRa))
		MsgInfo( STR0027 )
	Else
		Begin Transaction
			Acaa990Gra(nOpc)
		End Transaction
	Endif
EndIf
Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณacaa990PROบ Autor ณ Alessandro Eric    บ Data ณ  16/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao dos dados para a transfer๊ncia de aluno de       บฑฑ
ฑฑบ          ณ simulado.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณ ACAA990PRO                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบUso       ณ GE                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function ACAA990PRO()
Local lRet := .T.
Local aArea  := GetArea()
Local cCodsim := JED->JED_CODSIM
Local cNumPro := JED->JED_NUMPRO
Local cRa := JED->JED_NUMRA

DbSelectArea("JEC")
DbSetOrder(1)
If MsSeek(xFilial("JEC")+cDesSimu+cDesProva)

	DbSelectArea("JED")
	DbSetOrder(1)
	If MsSeek(xFilial("JED")+cDesSimu+cDesProva)

		If MsSeek(xFilial("JED")+cDesSimu+cDesProva+cRa)
			lRet := .F.
			cDesCurVig:= ""
			cDesPerLet:= ""
			cDesHabili:= ""
			cDesTurma := ""
			MsgAlert(STR0022) //"Aluno jแ cadastrado neste simulado e prova."
		Else
			DbSelectArea("JEE")
			DbSetOrder(1)
			If MsSeek(xFilial("JEE")+cDesSimu+cDesProva+cRa)
				lRet := .F.
				cDesCurVig:= ""
				cDesPerLet:= ""
				cDesHabili:= ""
				cDesTurma := ""
				MsgAlert(STR0023) //"Aluno jแ possuํ respostas neste simulado e prova."
			Else
				JED->(DbSetOrder(1))
				JED->(MsSeek(xFilial("JED")+cCodSim+cNumPro+cRa))
			    If ACAA990FIL()
					cDesCurVig:= JEC->JEC_CURVIG
					cDesPerLet:= JEC->JEC_PERLET
					cDesHabili:= JEC->JEC_HABILI
					cDesTurma := JEC->JEC_TURMA
				Else
					lRet := .F.
					cDesCurVig:= ""
					cDesPerLet:= ""
					cDesHabili:= ""
					cDesTurma := ""
					MsgAlert(STR0024)	 //"Simulado e prova de destino nใo sใo do mesmo perํodo e ano do simulado e prova de origem."
				Endif
							
			Endif
		Endif
	Else
		lRet := .F.
		cDesCurVig:= ""
		cDesPerLet:= ""
		cDesHabili:= ""
		cDesTurma := ""
		MsgAlert(STR0025)	 //"Simulado e prova nใo cont้m alunos cadastrados."
	Endif
Else
	lRet := .F.
	cDesCurVig:= ""
	cDesPerLet:= ""
	cDesHabili:= ""
	cDesTurma := ""
	MsgAlert(STR0026) //"Simulado e prova nใo cadastrados."
Endif
RestArea(aArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณacaa990FILบ Autor ณ Alessandro Eric    บ Data ณ  16/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Filtro para a consulta padrao JEC                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณ ACAA990FIL                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบUso       ณ GE                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function ACAA990FIL()
Local cCond := ".F."
Local cAux
Local aArea  := JED->(GetArea())

JEB->(dbSetOrder(1))
If JEB->(MsSeek(xFilial("JEB")+JED->JED_CODSIM))
	cAux := JEB->JEB_ANOLET + JEB->JEB_PERIOD
	JED->(dbSetOrder(1))

	If JED->(MsSeek(xFilial("JED")+JEC->JEC_CODSIM+JEC->JEC_PROVA))
	
		If JEB->(MsSeek(xFilial("JEB")+JEC->JEC_CODSIM))
			If JEB->JEB_ANOLET + JEB->JEB_PERIOD == cAux
				cCond := ".T."
			Endif
		
		Endif
	Endif
Endif
JED->(RestArea(aArea))
Return( &cCond )




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA990RA บ Autor ณ Alessandro Eric    บ Data ณ  14/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida o RA do aluno na GetDados.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณ Acaa99RA                                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบUso       ณ GE                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function ACAA990RA()
Local lRet := .T.
Local nInd
Local nIndA
Local nPosNumRA  := Ascan(aHeader,{|x| Alltrim(x[2]) == "JED_NUMRA" })

iF SubStr(ReadVar(),4) <> "JED_NUMRA"
	Return lRet
Endif


For nInd := 1 to len(aCols) - 1 
	if aCols[nInd][nPosNumRA] == M->JED_NUMRA .AND. !aCols[nInd][nUsado + 1]
		lRet := .F.
	Endif
Next nInd
If !lRet
	MsgAlert(STR0007) //"Aluno jแ cadastrado neste simulado"
Endif

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA990Vldบ Autor ณ Robson Avles       บ Data ณ  09/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao na digitacao dos campos da GetDados.             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณ ACAA990Vld()                                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบUso       ณ GE                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACAA990Vld()
Local lRet   := .T.
Local cCampo := ReadVar()
Local cQuery := ""
Local aArea  := GetArea()
If AllTrim( cCampo ) == "M->JED_FALTA" .And. M->JED_FALTA == "1"

	If GdFieldGet("JED_NOTA") <> 0 //Nota ja foi apontada
		lRet := MsgYesNo(STR0028)//"Nota jแ apontada. Deseja apontar falta?"
		if lRet
			GdFieldPut("JED_NOTA",0,n)
		Endif
	Endif

	//-- Verifico se existem apontamentos para o aluno.
	JEE->( dbSetOrder( 2 ) )
	If lRet .AND. JEE->( MsSeek( xFilial("JEE") + GdFieldGet( "JED_NUMRA", n ) + M->( JEC_CODSIM + JEC_PROVA ) ) )
		lRet := MsgYesNo(STR0029 + GdFieldGet( "JED_NUMRA", n ) + STR0030 )//"Jแ existem apontamentos para o Aluno : "**". Deseja apontar falta ? "
	EndIf
ElseIf AllTrim( cCampo ) == "M->JED_NUMRA" .And. GdFieldGet( "JED_FALTA", n ) == "1"
	//-- Verifico se existem apontamentos para o aluno.
	JEE->( dbSetOrder( 2 ) )
	If JEE->( MsSeek( xFilial("JEE") + M->JED_NUMRA + M->( JEC_CODSIM + JEC_PROVA ) ) )
		lRet := MsgYesNo(STR0029 + M->JED_NUMRA + STR0030 )//"Jแ existem apontamentos para o Aluno : "**". Deseja apontar falta ? "
	EndIf
ElseIf AllTrim(cCampo) == "M->JED_NOTA"

	If POSICIONE("JEB",1,xFilial("JEB")+JEC->JEC_CODSIM,"JEB_TIPO") == "2" //Avaliacao
		If M->JED_NOTA > 10
			lRet := .F.
			MsgAlert(STR0032)//"A nota informada ้ maior que 10."
		Endif
	Else
		cQuery := "SELECT SUM(JEA.JEA_PONTOS * JEA.JEA_PESO) AS NTOTQUESTA "
		cQuery += "       FROM " + RetSqlName("JEC") + " JEC "
		cQuery += " INNER JOIN " + RetSqlName("JEA") + " JEA ON JEC.JEC_CODGAB = JEA.JEA_CODGAB "
		cQuery += " WHERE JEC.JEC_CODGAB = '" + M->JEC_CODGAB  + "' "
		cQuery += "   AND JEC.JEC_PROVA  = '" + M->JEC_PROVA   + "' "
		cQuery += "   AND JEC.JEC_FILIAL = '" + xFilial("JEC") + "' "
		cQuery += "   AND JEA.JEA_FILIAL = '" + xFilial("JEA") + "' "
		cQuery += "   AND JEC.D_E_L_E_T_ = ' '
		cQuery += "   AND JEA.D_E_L_E_T_ = ' '
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYQUE", .F., .T.)
		dbSelectArea("QUERYQUE")
		
		If M->JED_NOTA > QUERYQUE->NTOTQUESTA
			lRet := .F.
			MsgAlert(STR0031 + Transform(QUERYQUE->NTOTQUESTA,"999"))//"A pontua็ใo informada ้ maior que a pontua็ใo total do simulado. Pontua็ใo mแxima "
		Endif
		QUERYQUE->(dbCloseArea())
	Endif
EndIf
RestArea(aArea)

Return( lRet )