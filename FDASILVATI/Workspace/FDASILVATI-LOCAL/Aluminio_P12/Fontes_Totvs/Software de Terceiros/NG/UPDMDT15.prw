#include "Protheus.ch"
#include "UPDNGCH.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMDT15 ³ Autor ³ Roger Rodrigues	    ³ Data ³27/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Passa o campo TO0_DESC2 para virtual                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDMDT15()

	Local cModulo := "MDT"
	Local bPrepar := {|| fMDT15INI() }
	Local nVersao := 01
	Local bFinish := {|| fMDT15FIM() }
	
	Private aLaudoSYP := {}
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMDT15INI ³ Autor ³ Roger Rodrigues       ³ Data ³27/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define as mudancas a serem feitas nos dicionarios          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMDT15													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMDT15INI()
Local cChave := ""
***************************************************
// -- Faz Carga do Array de Descricao
***************************************************
aLaudoSYP := {}
If NGCADICBASE("TO0_DESC2","A","TO0",.F.)
	dbSelectArea("TO0")
	dbSetOrder(1)
	dbGoTop()
	While !eof()
		//Verifica se eh prestador
		If (SuperGetMv("MV_MDTPS",.F.,"N",TO0->TO0_FILIAL) != "S")
			cChave := TO0->TO0_LAUDO
		ElseIf NGCADICBASE("TO0_CLIENT","A","TO0",.F.) .and. NGCADICBASE("TO0_LOJA","A","TO0",.F.)
			cChave := TO0->(TO0_CLIENT+TO0_LOJA+TO0_LAUDO)
		Endif
		If !Empty(TO0->TO0_DESC2) .and. (aScan( aLaudoSYP, {|x| x[1]+x[2] == TO0->TO0_FILIAL+cChave} ) == 0)
			aAdd(aLaudoSYP, {TO0->TO0_FILIAL, cChave, TO0->TO0_DESC2})
		Endif
		dbSelectArea("TO0")
		dbSkip()
	End
Endif
***************************************************
// -- Preparando SX2
***************************************************
aSX2 := {}
					 
aAdd(aSX2,{"TO0"})
					 
***************************************************
// -- Alteracao do SX3
***************************************************
aSX3Alter := {}
aAdd(aSx3Alter,{"TO0","TO0_DESCRI","X3_TAMANHO",80})
aAdd(aSx3Alter,{"TO0","TO0_DESCRI","X3_PROPRI","S"})
aAdd(aSx3Alter,{"TO0","TO0_DESC2","X3_TAMANHO",80})
aAdd(aSx3Alter,{"TO0","TO0_DESC2","X3_RELACAO","IF(INCLUI,'',MSMM(TO0->TO0_MMSYP2,80))"})
aAdd(aSx3Alter,{"TO0","TO0_DESC2","X3_CONTEXT","V"})
aAdd(aSx3Alter,{"TO0","TO0_DESC2","X3_PROPRI","S"})
aAdd(aSx3Alter,{"TO0","TO0_DESC2","X3_PICTURE","@!"})
	
aSX3 := {}
						
aAdd(aSX3,{	"TO0",Nil,"TO0_MMSYP2","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0600,STR0600,STR0600,; //Tit. Port.,Tit.Esp.,Tit.Ing. ***** "Cont. Descr."###"Cont. Descr."###"Cont. Descr."
				STR0601,STR0601,STR0601,; //Tit. Port.,Tit.Esp.,Tit.Ing. "Continuacao da Descricao"###"Continuacao da Descricao"###"Continuacao da Descricao"
				"@!",;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
***************************************************
// -- Inclusao de Helps
***************************************************
aHelp := {}
aAdd(aHelp,{"TO0_MMSYP2",STR0602}) // "Continuação da descrição do laudo."
aAdd(aHelp,{"TO0_DESC",STR0602}) // "Continuação da descrição do laudo."

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fMDT15FIM ºAutor  ³Roger Rodrigues     º Data ³  27/09/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Finaliza mudanças a serem efetuadas na base de dados        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³UPDMDT15                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT15FIM()
Local i

If TO0->(FieldPos("TO0_MMSYP2")) > 0
	For i:=1 to Len(aLaudoSYP)
		dbSelectarea("TO0")
		If (SuperGetMv("MV_MDTPS",.F.,"N",aLaudoSYP[i][1]) != "S")
			dbSetOrder(1)
		Else
			dbSetOrder(6)
		Endif
		If dbSeek(aLaudoSYP[i][1]+aLaudoSYP[i][2]) .and. Empty(TO0->TO0_MMSYP2)
			cFilAnt := aLaudoSYP[i][1]
			MSMM(,,, aLaudoSYP[i][3],1,,,"TO0","TO0_MMSYP2")
		Endif
	Next i
Endif

Return .T.