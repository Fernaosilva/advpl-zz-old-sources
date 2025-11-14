#include "Protheus.ch"
#include "UPDNGCH.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMDT17 ³ Autor ³ Roger Rodrigues	    ³ Data ³30/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criacao de Campo Filial no Plano de Acao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDMDT17()

	Local cModulo := "MDT"
	Local bPrepar := {|| fMDT17INI() }
	Local nVersao := 01
	Local bFinish := {|| fMDT17FIM() }
		
	Private aPlanos := {}
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMDT17INI ³ Autor ³ Roger Rodrigues       ³ Data ³30/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define as mudancas a serem feitas nos dicionarios          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMDT17													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMDT17INI()
Local cChave := ""
Local cPx1TNI, cPx2TNI, cPx3TNI
Local nTamFil := If(FindFunction("FWCodFil"),FWSizeFilial(),2)
***************************************************
// -- Faz Carga do Array de Descricao
***************************************************
aPlanos := {}
If NGSX2MODO("TNI") == "E"
	dbSelectArea("TNI")
	dbSetOrder(1)
	dbGoTop()
	While !eof()
		//Verifica se eh prestador
		If (SuperGetMv("MV_MDTPS",.F.,"N",TO0->TO0_FILIAL) != "S")
			cChave := TNI->TNI_CODPLA
		ElseIf NGCADICBASE("TNI_CLIENT","A","TNI",.F.) .and. NGCADICBASE("TNI_LOJA","A","TNI",.F.)
			cChave := TNI->(TNI_CLIENT+TNI_LOJA+TNI_CODPLA)
		Endif
		If !Empty(TNI->TNI_FUNRES) .and. (aScan( aPlanos, {|x| x[1]+x[2] == TNI->TNI_FILIAL+cChave} ) == 0)
			aAdd(aPlanos, {TNI->TNI_FILIAL, cChave})
		Endif
		dbSelectArea("TO0")
		dbSkip()
	End
Endif
***************************************************
// -- Preparando SX2
***************************************************
aSX2 := {}
					 
aAdd(aSX2,{"TNI"})
					 
***************************************************
// -- Alteracao do SX3
***************************************************
aSX3Alter := {}
aSX3 := {}
dbSelectArea("SX3")
dbSetOrder(2)
If !dbSeek("TNI_FILFUN")
	cPx1TNI := NGSX3PROXORD("TNI")
	cPx2TNI := Soma1(cPx1TNI)
	cPx3TNI := Soma1(cPx2TNI)
	aAdd(aSx3Alter,{ "TNI", "TNI_FUNRES", "X3_ORDEM"	, cPx2TNI })
	aAdd(aSx3Alter,{ "TNI", "TNI_NOMERE", "X3_ORDEM"	, cPx3TNI })
	aAdd(aSx3Alter,{ "TNI", "TNI_NOMERE", "X3_RELACAO"	, "MDT615RNOM()" })
	
	aAdd(aSX3,{	"TNI",cPx1TNI,"TNI_FILFUN","C",nTamFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0489,STR0489,STR0489,; //Tit. Port.,Tit.Esp.,Tit.Ing. "Filial Func."##"Filial Func."##"Filial Func."
					STR0489,STR0489,STR0489,; //Tit. Port.,Tit.Esp.,Tit.Ing. "Filial Func."##"Filial Func."##"Filial Func."
					"@!",;//Picture
					'MDT615FILF()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'cFilAnt',;//Relacao
					'XM0',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
Endif
***************************************************
// -- Alteracao do SX7
***************************************************
aSX7Alter := {}
aAdd(aSX7Alter, {"TNI_FUNRES","001","X7_CHAVE","xFILIAL('SRA',M->TNI_FILFUN)+M->TNI_FUNRES"})

***************************************************
// -- Alteracao do SXB
***************************************************
aSXB := {}
//Altera funcao de inclusao
dbSelectArea("SXB")
dbSetOrder(1)
If dbSeek("TNI   "+"30101")
	RecLock("SXB",.F.)
	dbDelete()
	MsUnlock("SXB")
Endif
If dbSeek("MDTTNI"+"30101")
	RecLock("SXB",.F.)
	dbDelete()
	MsUnlock("SXB")
	aADD(aSXB,{"MDTTNI","3","01","01",STR0337,STR0337,STR0337,"01#MDTA615INC('TNI',0,3)"	}) // "Cadastra Novo"
Endif
aADD(aSXB,{"TNI   ","3","01","01",STR0337,STR0337,STR0337,"01#MDTA615INC('TNI',0,3)"	}) // "Cadastra Novo"
***************************************************
// -- Inclusao de Helps
***************************************************
aHelp := {}
aAdd(aHelp,{"TNI_FILFUN",STR0505})//"Filial do Funcionário."

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fMDT17FIM ºAutor  ³Roger Rodrigues     º Data ³  27/09/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Finaliza mudanças a serem efetuadas na base de dados        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³UPDMDT17                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT17FIM()
Local i

If TNI->(FieldPos("TNI_FILFUN")) > 0
	For i:=1 to Len(aPlanos)
		dbSelectarea("TNI")
		If (SuperGetMv("MV_MDTPS",.F.,"N",aPlanos[i][1]) != "S")
			dbSetOrder(1)
		Else
			dbSetOrder(5)
		Endif
		If dbSeek(aPlanos[i][1]+aPlanos[i][2]) .and. Empty(TNI->TNI_FILFUN) .and. !Empty(TNI->TNI_FUNRES)
			RecLock("TNI",.F.)
			TNI->TNI_FILFUN := aPlanos[i][1]
			MsUnlock("TNI")
		Endif
	Next i
Endif

Return .T.