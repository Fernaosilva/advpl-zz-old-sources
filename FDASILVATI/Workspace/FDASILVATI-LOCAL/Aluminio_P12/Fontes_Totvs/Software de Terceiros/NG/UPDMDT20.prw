#include "Protheus.ch"
#include "UPDNGCH.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMDT20 ³ Autor ³ Roger Rodrigues	    ³ Data ³16/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criacao de Campo Filial no Plano de Acao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDMDT20()

	Local cModulo := "MDT"
	Local bPrepar := {|| fMDT20INI() }
	Local nVersao := 02
	Local bFinish := {|| fMDT20FIM() }

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMDT20INI ³ Autor ³ Roger Rodrigues       ³ Data ³16/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define as mudancas a serem feitas nos dicionarios          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMDT20													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMDT20INI()
Local nTamFil := If(FindFunction("FWCodFil"),FWSizeFilial(),2)

***************************************************
// -- Preparando SX2
***************************************************
aSX2 := {}
					 
aAdd(aSX2,{"TNC"})
					 
***************************************************
// -- Alteracao do SX3
***************************************************
aSX3Alter := {}
aAdd(aSx3Alter,{"TNC","TNC_NUMFIC","X3_TRIGGER","S"})

aSX3 := {}
aAdd(aSX3,{	"TNC",Nil,"TNC_FILFUN","C",nTamFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0489,STR0489,STR0489,; //Tit. Port.,Tit.Esp.,Tit.Ing. "Filial Func."##"Filial Func."##"Filial Func."
				STR0489,STR0489,STR0489,; //Tit. Port.,Tit.Esp.,Tit.Ing. "Filial Func."##"Filial Func."##"Filial Func."
				"@!",;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'A640FILFUN()',;//Relacao
				'XM0',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

***************************************************
// -- Inclusao de Gatilhos
***************************************************
aSx7 := {}
aAdd(aSx7,{"TNC_NUMFIC","003","A640FILFUN()","TNC_FILFUN","P","S","TM0",1,'xFILIAL("TM0")+M->TNC_NUMFIC'," ","S"})

***************************************************
// -- Inclusao de Helps
***************************************************
aHelp := {}
aAdd(aHelp,{"TNC_FILFUN",STR0505})//"Filial do Funcionário."

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fMDT20FIM ºAutor  ³Roger Rodrigues     º Data ³  16/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Finaliza mudanças a serem efetuadas na base de dados        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³UPDMDT20                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT20FIM()
Local aArea		:= GetArea()
Local cEmpresa	:= SM0->M0_CODIGO
Local cFilFun	:= ""
Local cModoTNC  := NGSX2MODO("TNC")
Local cModoTM0  := NGSX2MODO("TM0")

If TNC->(FieldPos("TNC_FILFUN")) > 0
	dbSelectArea("TNC")
	dbSetOrder(1)
	dbGoTop()
	While !eof()
		If !Empty(TNC->TNC_NUMFIC) .and. Empty(TNC->TNC_FILFUN)//So considera as que tem Ficha e estao sem FilFun
			If !Empty(TNC->TNC_FILIAL) .and. cModoTNC != "C"//Se a TNC for Exclusiva somente faz replica
				RecLock("TNC",.F.)
				TNC->TNC_FILFUN := TNC->TNC_FILIAL
				MsUnlock("TNC")
			Else
				dbSelectArea("TM0")
				dbSetOrder(1)
				If dbSeek(xFilial("TM0",TNC->TNC_FILIAL)+TNC->TNC_NUMFIC)
					If !Empty(TM0->TM0_FILIAL) .and. !Empty(TM0->TM0_FILFUN) .and. cModoTM0 != "C"
						RecLock("TNC",.F.)
						TNC->TNC_FILFUN := TM0->TM0_FILFUN
						MsUnlock("TNC")
					ElseIf Empty(TM0->TM0_MAT)
						RecLock("TNC",.F.)
						TNC->TNC_FILFUN := TM0->TM0_FILFUN
						MsUnlock("TNC")
					Else
						dbSelectArea("SRA")
						dbSetOrder(1)
						If dbSeek(xFilial("SRA")+TM0->TM0_MAT)
							aArea := GetArea()
							cFilFun := fRetFilFun(cEmpresa,TM0->TM0_FILFUN+Space(Len(SRE->RE_FILIALD)-Len(TM0->TM0_FILFUN)),TM0->TM0_MAT,TNC->TNC_DTACID)
							RestArea(aArea)
							RecLock("TNC",.F.)
							TNC->TNC_FILFUN := cFilFun
							MsUnlock("TNC")
						Endif
					Endif
				Endif
			Endif
		Endif
		dbSelectArea("TNC")
		dbSkip()
	End
Endif

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fRetFilFunºAutor  ³Roger Rodrigues     º Data ³  17/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna Empresa e Filial do Funcionario no perdiodo         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fRetFilFun(cEmp,cFilFun,cMat,dData,dDataStop)
Local cRetFil := ""
Local cEmpSeek:= "", cFilSeek:= "", cMatSeek := "", dDataSeek := STOD("")
Default dDataStop := STOD("")

//Verifica ultima transferencia
dbSelectArea("SRE")
dbSetOrder(2)//RE_EMPP+RE_FILIALP+RE_MATP
dbSeek(cEmp+cFilFun+cMat)
While !eof() .and. SRE->(RE_EMPP+RE_FILIALP+RE_MATP) == cEmp+cFilFun+cMat
	If SRE->RE_DATA <= dDataStop .or. Empty(dDataStop)
		If dDataSeek <= SRE->RE_DATA .and. (SRE->RE_EMPD+SRE->RE_FILIALD != cEmp+cFilFun .and. SRE->RE_EMPP+SRE->RE_FILIALP != cEmp+cFilFun)
			cEmpSeek	:= SRE->RE_EMPD
			cFilSeek	:= SRE->RE_FILIALD
			cMatSeek	:= SRE->RE_MATD
			dDataSeek	:= SRE->RE_DATA
		Endif
	Endif
	dbSelectArea("SRE")
	dbSkip()
End

If Empty(dDataSeek)
	cRetFil := cFilFun
ElseIf dData >= dDataSeek
	cRetFil := cFilFun
Else
	cRetFil := fRetFilFun(cEmpSeek,cFilSeek,cMatSeek,dData,dDataSeek)
	If Empty(cRetFil)
		cRetFil := cFilSeek
	Endif
Endif

Return cRetFil