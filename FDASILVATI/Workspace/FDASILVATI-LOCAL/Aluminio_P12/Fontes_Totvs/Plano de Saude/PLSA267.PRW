#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSMGER.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA267   º Autor ³SUSTENTACAO         º Data ³  24/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro da DMED                                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA267()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea	:= GetArea()
Private cCadastro := "Cadastro da Dmed"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta um aRotina proprio                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina := MenuDef()
PRIVATE aCdCores  	:= { 	{ 'BR_VERDE'	, 'Registro Aguardando Envio' },; 
							{ 'BR_VERMELHO'	, 'Registro Enviado para Arquivo' }}
Private cString := "B5A"					  	

If ExistBlock("PL267MEN")
	aRotina := ExecBlock( "PL267MEN",.F.,.F.,{aRotina} )
EndIf

AjustaSXB()
AjustaSX3()

dbSelectArea(cString)
dbSetOrder(1)

B5A->(DbSeek(xFilial("B5A")))
B5A->(mBrowse( 6,1,22,75,cString,,,,,,,,,,, .T. ))
RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Darcio R. Sporl       ³ Data ³27/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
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
Static Function MenuDef()
Local 	aRotina := {	{"Pesquisar"	,"AxPesqui"		,0	,1	, 0, .F.} ,;
             		  	{"Visualizar"	,"AxVisual"		,0	,2	, 0, .F.} ,;
 					  	{"Incluir"		,"AxInclui"		,0	,3	, 0, .F.} ,;
  					  	{"Alterar"		,"AxAltera"		,0	,4 	, 0, .F.} ,;
  					  	{"Excluir"		,"AxDeleta"		,0	,5 	, 0, .F.} } 

Return(aRotina)

Static Function AjustaSX3()

dbSelectArea("SX3")
SX3->(dbSetOrder(2))

If SX3->(dbSeek("B5A_CODINT")) .And. (SX3->X3_VALID != 'ExistCpo("BA0")' .Or. SX3->X3_RELACAO != 'PlsIntPad()' .Or. SX3->X3_F3 != 'B89PLS')
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID   := 'ExistCpo("BA0")'
	SX3->X3_RELACAO := 'PlsIntPad()'
	SX3->X3_F3      := 'B89PLS'
	SX3->(msUnLock())
EndIf

If SX3->(dbSeek("B5A_CODEMP")) .And. SX3->X3_F3 != 'BJLPLS'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_F3 := 'BJLPLS'
	SX3->(msUnLock())
EndIf

If SX3->(dbSeek("B5A_MATRIC")) .And. SX3->X3_F3 != 'B5ABA3'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_F3 := 'B5ABA3'
	SX3->(msUnLock())
EndIf

If SX3->(dbSeek("B5A_TIPREG")) .And. (SX3->X3_F3 != 'B5ABA1' .Or. SX3->X3_VALID != 'A267Nom()')
	SX3->(RecLock("SX3",.F.))
	SX3->X3_F3    := 'B5ABA1'
	SX3->X3_VALID := 'A267Nom()'
	SX3->(msUnLock())
EndIf

If SX3->(dbSeek("B5A_DIGITO")) .And. SX3->X3_VISUAL != 'V'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VISUAL := 'V'
	SX3->(msUnLock())
EndIf

If SX3->(dbSeek("B5A_RELDEP")) .And. SX3->X3_VISUAL != 'V'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VISUAL := 'V'
	SX3->(msUnLock())
EndIf

If SX3->(dbSeek("B5A_CPFTIT")) .And. SX3->X3_VALID != 'Cgc(M->B5A_CPFTIT)'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID := 'Cgc(M->B5A_CPFTIT)'
	SX3->(msUnLock())
EndIf

If SX3->(dbSeek("B5A_CPFDEP")) .And. SX3->X3_VALID != 'Cgc(M->B5A_CPFDEP)'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID := 'Cgc(M->B5A_CPFDEP)'
	SX3->(msUnLock())
EndIf

If SX3->(dbSeek("B5A_CPFRDA")) .And. SX3->X3_VALID != 'Cgc(M->B5A_CPFRDA)'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID := 'Cgc(M->B5A_CPFRDA)'
	SX3->(msUnLock())
EndIf

Return Nil

Static Function AjustaSXB()
Local nJ 	  := 0
Local nI      := 0
Local aSXB 	  := {}      
Local aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
dbSelectArea("SXB")
SXB->(DbSetOrder(1))

If !SXB->(dbSeek("B5ABA1"))
	aAdd(aSXB,{"B5ABA1","1","01","DB","Tipo de registro","","","BA1",""})
	aAdd(aSXB,{"B5ABA1","2","01","01","Tipo de registro","","","",""})
	aAdd(aSXB,{"B5ABA1","4","01","01","Operadora","","","BA1->BA1_CODINT",""})
	aAdd(aSXB,{"B5ABA1","4","01","02","Empresa"  ,"","","BA1->BA1_CODEMP",""})
	aAdd(aSXB,{"B5ABA1","4","01","03","Matrícula","","","BA1->BA1_MATRIC",""})
	aAdd(aSXB,{"B5ABA1","4","01","03","Tip. Reg.","","","BA1->BA1_TIPREG",""})
	aAdd(aSXB,{"B5ABA1","5","01",""  ,"","","","BA1->BA1_TIPREG",""})
	aAdd(aSXB,{"B5ABA1","6","01",""  ,"","","","BA1->(BA1_CODINT==M->B5A_CODINT .And. BA1_CODEMP==M->B5A_CODEMP .And. BA1_MATRIC==M->B5A_MATRIC)",""})
EndIf

If !SXB->(dbSeek("B5ABA3"))
	aAdd(aSXB,{"B5ABA3","1","01","DB","Matrícula","","","BA3",""})
	aAdd(aSXB,{"B5ABA3","2","01","01","Matrícula","","","",""})
	aAdd(aSXB,{"B5ABA3","4","01","01","Operadora","","","BA3->BA3_CODINT",""})
	aAdd(aSXB,{"B5ABA3","4","01","02","Empresa"  ,"","","BA3->BA3_CODEMP",""})
	aAdd(aSXB,{"B5ABA3","4","01","03","Matrícula","","","BA3->BA3_MATRIC",""})
	aAdd(aSXB,{"B5ABA3","5","01",""  ,"","","","BA3->BA3_MATRIC",""})
	aAdd(aSXB,{"B5ABA3","6","01",""  ,"","","","BA3->(BA3_CODINT==M->B5A_CODINT .And. BA3_CODEMP==M->B5A_CODEMP)",""})
EndIf

For nI := 1 To Len(aSXB)
	If !SXB->(MsSeek(aSXB[nI][1]+aSXB[nI][2]+aSXB[nI][3]+aSXB[nI][4]))
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	Endif
	
	For nJ:=1 To Len(aSXB[nI])
		If !Empty(FieldName(FieldPos(aEstrut[nJ]))) .And. aSXB[nI,nJ] != NIL
			FieldPut(FieldPos(aEstrut[nJ]),aSXB[nI,nJ])
		EndIf
	Next nJ
	
	dbCommit()
	MsUnLock()
Next nI

Return Nil

Function A267Nom()
	If !Empty(M->B5A_CODINT) .And. !Empty(M->B5A_CODEMP) .And. !Empty(M->B5A_MATRIC) .And. !Empty(M->B5A_TIPREG)
		BA1->(dbSetOrder(2))
		If BA1->(dbSeek(xFilial("BA1")+M->(B5A_CODINT+B5A_CODEMP+B5A_MATRIC+B5A_TIPREG), .F.))
			M->B5A_DIGITO := BA1->BA1_DIGITO
			M->B5A_NOMUSR := BA1->BA1_NOMUSR
			M->B5A_DATNAS := BA1->BA1_DATNAS
			If B5A->(FieldPos("B5A_MATVID")) > 0
				M->B5A_MATVID := BA1->BA1_MATVID
			EndIf
			M->B5A_RELDEP := M260GrPa(BA1->BA1_GRAUPA)
			If BA1->BA1_TIPUSU == GetNewPar("MV_PLCDTIT","T")
				M->B5A_CPFTIT := BA1->BA1_CPFUSR
				M->B5A_CPFDEP := Space(14)
			Else
				M->B5A_CPFDEP := BA1->BA1_CPFUSR
				M->B5A_CPFTIT := Space(14)
			EndIf
		Else
			MsgInfo("Usuário não encontrado para a matrícula informada.")
			Return .F.
		EndIf
	EndIf
Return .T.