#Include "PROTHEUS.CH"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CtbUpdX3  ³ Autor ³ Simone Mie Sato	    ³ Data ³ 13.12.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizar o X3_RESERV dos campos	CT2_DTTX??                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbUpdSX3 									              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCtb                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbUpdX3()

Local aSaveArea	:= GetArea()
Local nCont		:= 0                           
Local cUsado	:= ""

cUsado	:= Repl(Chr(128),14)
cUsado 	+= "á"

For nCont	:= 2 to __nQuantas

	AjustaSx3("CT2_DTTX"+StrZero(nCont,2),	{ 	{ "X3_RESERV", "€À" }},{}, {}, "" )  
								
	AjustaSx3("CT2_DTTX"+StrZero(nCont,2), 	{ { "X3_VALID", 'CtbDtVenc(M->CT2_DTTX'+StrZero(nCont,2)+',TMP->CT2_VALOR,'+STR(nCont,1)+')' } }, { }, { },"" )	
	
	AjustaSx3("CT1_CVD"+StrZero(nCont,2), 	{ { "X3_CBOX", "1=Diaria;2=Media;3=Mensal;4=Informada;5=Nao tem Conversao;6=Fixa;7=Mensal Historica;8=Media Historica;9=Vencimento" } },;
							{ { "X3_CBOXSPA", "1=Diaria;2=ProMedio;3=Mensual;4=Informada;5=No tiene Conversion;6=Fixa;7=Mensal Historica;8=Media Historica;9=Vencimento"  } },;
							{ { "X3_CBOXENG", "1=Daily;2=Average;3=Monthly;4=Entered;5=No Conversion;6=Fixa;7=Mensal Historica;8=Media Historica;9=Vencimento"  } },"Titulo" )

	AjustaSx3("CT1_CVC"+StrZero(nCont,2), 	{ { "X3_CBOX", "1=Diaria;2=Media;3=Mensal;4=Informada;5=Nao tem Conversao;6=Fixa;7=Mensal Historica;8=Media Historica;9=Vencimento"} },;
							{ { "X3_CBOXSPA", "1=Diaria;2=ProMedio;3=Mensual;4=Informada;5=No tiene Conversion;6=Fixa;7=Mensal Historica;8=Media Historica;9=Vencimento"  } },;
							{ { "X3_CBOXENG", "1=Daily;2=Average;3=Monthly;4=Entered;5=No Conversion;6=Fixa;7=Mensal Historica;8=Media Historica;9=Vencimento" } },"Titulo"  )
							
	AjustaSx3("CT1_CVD"+StrZero(nCont,2), 	{ { "X3_VALID", 'Pertence("123456789")' } }, { }, { },"" )
	
	AjustaSx3("CT1_CVC"+StrZero(nCont,2), 	{ { "X3_VALID", 'Pertence("123456789")' } }, { }, { },"" )
	
	AjustaSx3("CT2_CRCONV", 	{ { "X3_CBOX", "1=Diaria;2=Media;3=Mensal;4=Informada;5=Nao tem Conversao;6=Fixa;7=Mensal Historica;8=Media Historica;9=Vencimento" } },;
							{ { "X3_CBOXSPA", "1=Diaria;2=ProMedio;3=Mensual;4=Informada;5=No tiene Conversion;6=Fixa;7=Mensal Historica;8=Media Historica;9=Vencimento"  } },;
							{ { "X3_CBOXENG", "1=Daily;2=Average;3=Monthly;4=Entered;5=No Conversion;6=Fixa;7=Mensal Historica;8=Media Historica;9=Vencimento"  } },"Titulo" )


	
Next
     
     
MsgInfo("ATUALIZADO...")                            

RestArea(aSaveArea)

Return                                                                                          

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX3    ³ Autor ³ Wagner Mobile Costa	³ Data ³ 21/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta campos do SX3 caso a condicao seja estabelecida         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaCBOX( cCampo, cCombPor, cCombSpa, cCombEng, cCondicao )	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ CTBA160                                                    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Campo para correcao do combo                       	  ³±±
±±³          ³ ExpA1 = Novo conteudo do combo em portugues                	  ³±±
±±³          ³ ExpA2 = Novo conteudo do combo em espanhol                 	  ³±±
±±³          ³ ExpA3 = Novo conteudo do combo em ingles                   	  ³±±
±±³          ³ ExpC2 = String que deve conter para atualizacao ser executada  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx3(cCampo, aCpoPor, aCpoSpa, aCpoEng, cCondicao)

Local aArea := GetArea(), nIndice, lCondicao

If ValType(aCpoPor) = "C"		// A variavel pode ser passada tambem como string
	aCpoPor := { { "X3_CBOX", aCpoPor } }		// Pois eh convertida para matriz
	aCpoSpa := { { "X3_CBOXSPA", aCpoSpa } }
	aCpoEng := { { "X3_CBOXENG", aCpoEng } }
Endif

DbSelectArea("SX3")
DbSetOrder(2)
MsSeek(cCampo)

If ValType(cCondicao) = "B"
	lCondicao := Eval(cCondicao)
Else
	lCondicao := ! cCondicao $ AllTrim(&(aCpoPor[1][1]))
Endif
If Found() .And. lCondicao
	RecLock("SX3", .F.)
	For nIndice := 1 To Len(aCpoPor)
		Replace &(aCpoPor[nIndice][1]) With aCpoPor[nIndice][2]
	Next
	For nIndice := 1 To Len(aCpoSpa)
		Replace &(aCpoSpa[nIndice][1]) With aCpoSpa[nIndice][2]
	Next
	For nIndice := 1 To Len(aCpoEng)
		Replace &(aCpoEng[nIndice][1]) With aCpoEng[nIndice][2]
	Next
	MsUnLock()
Endif

RestArea(aArea)

Return .T.


                                                                                                