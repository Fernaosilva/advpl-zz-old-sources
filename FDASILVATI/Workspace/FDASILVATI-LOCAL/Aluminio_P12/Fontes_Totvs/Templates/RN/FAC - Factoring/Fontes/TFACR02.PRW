/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TFACR02  ³ Autor ³  Jose Choite Kita Jr  ³ Data ³ 02/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Bordero de Operacao                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
TEMPLATE FUNCTION TFACR02

SetPrvt("M_PAG,CTAMANHO,NCARACTER,LIMITE,AORDEM,CTITULO")
SetPrvt("NLASTKEY,ARETURN,CNOMPROG,CNOMEREL,ADRIVER,CCOMPAC")
SetPrvt("CNORMAL,CDRIVE,CNOMEIMP,CALIAS,CCABEC1,CCABEC2,NLIN")
ChkTemplate("FAC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros usados na rotina                   ³
//³ mv_par01         numero da operacao           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPerg := "TFCR02"
GeraX1()
IF !Pergunte(cPerg,.T.)
	return
ENDIF
dbSelectArea("LC8")
dbSetOrder(1)
if !dbSeek(xFilial("LC8")+MV_PAR01)
	MsgStop(OemToAnsi("Operacao não encontrada!"))
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o SetPrint                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias   := "LC8"
cTitulo  := "Bordero de Operacao"
cNomProg := "TFACR02"
cNomeRel := "TFACR02"
cDesc1  	:= "Emite Bordero de Operacao"
cDesc2  	:= ""
cDesc3  	:= ""
cTamanho := "P"
nCaracter:= 15
Limite   := 80            // 80/132/220
aOrdem   := {}           // Ordem do Relatorio
nLastKey := 0
aReturn  := { "Zebrado", 1,"Administracao", 2, 1, 1, "",1 }

aDriver := LeDriver()
cCompac := aDriver[1]
cNormal := aDriver[2]
cDrive   := "Epson.drv"
cNomeImp := "LPT1"
cCabec1  := ""
cCabec2  := ""

cNomeRel := SetPrint(cAlias,cNomeRel,cPerg ,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,cTamanho,nil,nil,nil)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cAlias)

If nLastKey == 27
	Return
Endif


// Posiciona Fornecedor
DbSelectArea("SA2")
dbSetOrder(1)
dbSeek(xFilial("SA2")+LC8->LC8_CODCLI+LC8->LC8_LOJA)


IF aReturn[5]==1  // TELA
	cImpM   := ""
	cImpN := ""	
ELSE
	//  MATRICIAL
	cImpM   := chr(15)
	cImpN   := chr(18)
ENDIF

nLin := 0
m_pag := 1
ImpCab()


DbSelectArea("LCA")
DbSetOrder(1)
dbseek(xFilial("LCA")+LC8->LC8_NUMOPE)

While !Eof() .and. LC8->LC8_NUMOPE == LCA->LCA_NUMOPE .and. xFilial("LCA")==LCA->LCA_FILIAL
	
	@ nLin,000 Psay LCA->LCA_NUMDOC
	@ nLin,010 Psay LCA->LCA_VENCRE
	@ nLin,022 Psay transform(LCA->LCA_CGCSAC,"@R 99.999.999/9999-99") + " " + Substr(POSICIONE("SA1",1,XFILIAL("SA1")+LCA->LCA_CGCSAC,"A1_NOME"),1,30)
	@ nLin,073 Psay transform(LCA->LCA_VALDOC,"@E 999,999,999.99")
	@ nLin,089 Psay transform(LCA->LCA_VALLIQ,"@E 999,999,999.99")
	@ nLin,105 Psay LCA->LCA_CODBCO + " " + substr(POSICIONE("SA6",1,XFILIAL("SA6")+LCA->LCA_CODBCO,"A6_NOME"),1,21)
	nLin++

	DbSkip()

	IF nLin > 60
		@ nLin,00 PSAY "Continua na proxima pagina ..."
		ImpCab()
	ENDIF
Enddo

@ nLin,00 Psay replicate("-",132)
nLin++

@ nLin,00 Psay "Total " + transform(LC8->LC8_VALOPE,"@e 999,999,999.99") + "        Fator " + transform(LC8->LC8_FATNEG,"@E 999.999999") + "        Vlr. Liquido " + transform(LC8->LC8_LIQOPE,"@e 999,999,999.99") + "        Liq. Liberado " + transform(LC8->LC8_LIQPAG,"@e 999,999,999.99")
nLin+=5
@ nLin,00 Psay PADl(alltrim(SM0->M0_CIDCOB) + "  " + Str(Day(ddatabase),2) + " de " + alltrim(MesExtenso(Month(ddatabase)))+" de "+alltrim(Str(Year(ddatabase))),132)
nLin++                

@nLin,000 PSAY cimpN


SET DEVICE TO SCREEN
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(cNomeRel)
Endif

MS_FLUSH()
Return()



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ImpCab   ³ Autor ³  Jose Choite Kita Jr  ³ Data ³ 02/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime cabecalho                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ImpCab()
IF m_pag # 1
	EJECT
ENDIF
SETPRC(0,0)
nLin := 3


@nLin,00  PSAY cImpM+"Bordero N. " + LC8->LC8_NUMOPE
@nLin,122 PSAY "Pagina " + strzero(m_pag++,3)
nLin +=2
IF m_pag == 2 // Esta imprimindo a 1, mas já incrementou  a pagina
	@ nLin++,00 Psay 'Empresa..: ' + SA2->A2_NOME
	@ nLin++,00 Psay 'CGC/CPF..: ' + transform(SA2->A2_CGC,"@R 99.999.999/9999-99")
	@ nLin++,00 Psay 'Endereco.: ' + SA2->A2_END + "  -  "  + SA2->A2_BAIRRO
	@ nLin,00 Psay Transform(SA2->A2_CEP,"@R 99.999-999") + '  ' + ALLTRIM(SA2->A2_MUN) + "-"  + SA2->A2_EST
	nLin +=3
	@ nLin++,00 Psay "Relacao de Titulos Enviados para negocio em " + DTOC(LC8->LC8_DATOPE)
ENDIF
@ nLin++,00 Psay replicate("-",132)

//          1         2         3         4         5         6         7         8         9         1         2         3
//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
@ nLin,00 Psay "Titulo    Vencimento  Sacado                                               Valor Titulo   Valor Liquido  Carteira"
nLin++
@ nLin,00 Psay replicate("-",132)
nLin++
RETURN



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraX1   ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas inclu¡ndo-as caso n„o existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraX1()
Local aArea:=GetArea()

dbSelectArea("SX1")
SX1->(DbSetOrder(1))
SX1->(DbGoTop())
IF !SX1->(DbSeek(cPerg+"01"))
	PutSX1(cPerg,"01","Operacao ","","","mv_ch1","C",06,0,0,"G","","","","","MV_PAR01","","",""," ","","",""," "," "," "," "," "," ","","","")
EndIf

RestArea(aArea)

Return


