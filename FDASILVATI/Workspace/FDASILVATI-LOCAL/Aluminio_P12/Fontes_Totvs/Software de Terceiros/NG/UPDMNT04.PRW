#Include "Protheus.ch"
#include "UPDNGCH.CH"

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€" 
#define X3_RESERV_NAOUSADO "€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo
#define X3_RESERV_OBRIGAT 'A€'
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMNT04 ³ Autor ³ Felipe Nathan Welter  ³ Data ³ 26/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Criacao do campo TL_PCTHREX e TT_PCTHREX, para possibilitar³±±
±±³          ³ ao usuario digitar um valor no campo de hora extra, ao in- ³±±
±±³          ³ ves de selecionar conteudo predefinido no combobox.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAMNT - Manutencao de Ativos                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³ UPDMNT64 correspondente na v10                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDMNT04()
	Local cModulo := "MNT" 
	Local bPrepar := {|| UPDMNT04INI() }
	Local nVersao := 1
	Local bFinish := {|| UPDMNT04FIM() }
	Local bVerEmp := {|| .T.}
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
	
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDMNT04INI³ Autor ³ Felipe Nathan Welter ³ Data ³ 26/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT04                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDMNT04INI()
	
	aSX2 := {}
	aSIX := {}
	aSX3 := {}
	aSX6 := {}
	aSX7 := {}
	aSXB := {}
	aSx3Alter := {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2/SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	If !NGCADICBASE("TL_PCTHREX","A","STL",.F.)
		
		aAdd(aSX2,{"STL",Nil,Nil,Nil,Nil,Nil,Nil})
		
		dbSelectArea("SX3")
		dbSetOrder(02)
		dbSeek("TL_HREXTRA")
		
		aAdd(aSX3,{"STL",SX3->X3_ORDEM,"TL_PCTHREX","N",06,2,;           //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		            SX3->X3_TITULO,SX3->X3_TITSPA,SX3->X3_TITENG,;       //Tit. Port.,Tit.Esp.,Tit.Ing. 
		            SX3->X3_DESCRIC,SX3->X3_DESCSPA,SX3->X3_DESCENG,;    //Desc. Port.,Desc.Esp.,Desc.Ing.
		            "999.99",;                                           //Picture
		            "Positivo()" ,;                                      //Valid
		            X3_USADO_EMUSO,;                                     //Usado
		            "IF(INCLUI,0,STL->TL_PCTHREX)" ,;                    //Relacao
		            " ",1,X3_RESERV_NAOUSADO," "," ",;                   //F3,Nivel,Reserv,Check,Trigger
		            "S"," ","A"," "," ",;                                //Propri,Browse,Visual,Context,Obrigat
		            " ",;                                                //VldUser
		            " "," "," ",;                                        //Box Port.,Box Esp.,Box Ing.
		            " ",SX3->X3_WHEN," "," "," "     })                  //PictVar,When,Ini BRW,GRP SXG,Folder
	
		cPxSTL :=  NGSX3PROXORD("STL")
		aAdd(aSx3Alter,{"STL","TL_HREXTRA","X3_ORDEM",cPxSTL})
		aAdd(aSx3Alter,{"STL","TL_HREXTRA","X3_USADO",X3_USADO_NAOUSADO})
		aAdd(aSx3Alter,{"STL","TL_HREXTRA","X3_RESERV",X3_RESERV_NAOUSADO})
		
	EndIf
	
	
	If !NGCADICBASE("TT_PCTHREX","A","STT",.F.)
		
		aAdd(aSX2,{'STT',Nil,Nil,Nil,Nil,Nil,Nil})
		
		dbSelectArea("SX3")
		dbSetOrder(02)
		dbSeek("TT_HREXTRA")
		
		aAdd(aSX3,{"STT",SX3->X3_ORDEM,"TT_PCTHREX","N",06,2,;           //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		            SX3->X3_TITULO,SX3->X3_TITSPA,SX3->X3_TITENG,;       //Tit. Port.,Tit.Esp.,Tit.Ing. 
		            SX3->X3_DESCRIC,SX3->X3_DESCSPA,SX3->X3_DESCENG,;    //Desc. Port.,Desc.Esp.,Desc.Ing.
		            "999.99",;                                           //Picture
		            "Positivo()" ,;                                      //Valid
		            X3_USADO_EMUSO,;                                     //Usado
		            "IF(INCLUI,0,STT->TT_PCTHREX)" ,;                    //Relacao
		            " ",1,X3_RESERV_NAOUSADO," "," ",;                   //F3,Nivel,Reserv,Check,Trigger
		            "S"," ","A"," "," ",;                                //Propri,Browse,Visual,Context,Obrigat
		            " ",;                                                //VldUser
		            " "," "," ",;                                        //Box Port.,Box Esp.,Box Ing.
		            " "," "," "," "," "     })                           //PictVar,When,Ini BRW,GRP SXG,Folder
	
		cPxSTT :=  NGSX3PROXORD("STT")
		aAdd(aSx3Alter,{"STT","TT_HREXTRA","X3_ORDEM",cPxSTT})
		aAdd(aSx3Alter,{"STT","TT_HREXTRA","X3_USADO",X3_USADO_NAOUSADO})
		aAdd(aSx3Alter,{"STT","TT_HREXTRA","X3_RESERV",X3_RESERV_NAOUSADO})
		
	EndIf
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aHelp := {}
	aAdd(aHelp,{'TL_PCTHREX','Percentual a ser aplicado ao custo da mão-de-obra alocada para a ordem de serviço, referente ao trabalho em hora extra.'})
	aAdd(aHelp,{'TT_PCTHREX','Percentual a ser aplicado ao custo da mao-de-obra alocada para a ordem de serviço, referente ao trabalho em hora extra.'})
	
Return 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDMNT04FIM³ Autor ³ Felipe Nathan Welter ³ Data ³ 26/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que faz alteracoes finais no dicionario              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT04                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDMNT04FIM()

Local cQuery

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºATUALIZA STL   º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
cQuery := " UPDATE "+RetSQLName("STL")
cQuery += " SET TL_PCTHREX = TL_HREXTRA"
cQuery += " WHERE D_E_L_E_T_ <> '*'"

If TcSqlExec(cQuery) < 0
	
	dbSelectArea("STL")
	dbGoTop()
	While STL->(!Eof())
		If !Empty(STL->TL_HREXTRA)
			RecLock("STL",.F.)
			STL->TL_PCTHREX := Val(STL->TL_HREXTRA)
			MsUnlock("STL")
		EndIf
		STL->(dbSkip())
	EndDo
EndIf

NGUpdObserv(STR0134+STR0135+"STL")//"Alterados "##" registros da tabela "

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºATUALIZA STT   º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
cQuery := " UPDATE "+RetSQLName("STT")
cQuery += " SET TT_PCTHREX = TT_HREXTRA"
cQuery += " WHERE D_E_L_E_T_ <> '*'"

If TcSqlExec(cQuery) < 0
	
	dbSelectArea("STT")
	dbGoTop()
	While STT->(!Eof())
		If !Empty(STT->TT_HREXTRA)
			RecLock("STT",.F.)
			STT->TT_PCTHREX := Val(STT->TT_HREXTRA)
			MsUnlock("STT")
		EndIf
		STT->(dbSkip())
	EndDo
EndIf

NGUpdObserv(STR0134+STR0135+"STT")//"Alterados "##" registros da tabela "

Return Nil