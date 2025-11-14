#Include "Protheus.ch"
#INCLUDE "UPDNGCH.CH"
#define UPDVERSAO 2

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€" 

#define X3_RESERV_NAOUSADO "€€"
#define X3_RESERV_USADO "þÀ"
#define X3_RESERV_OBRIGAT 'A€'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMDT29 ³ Autor ³Jackson Machado        ³ Data ³02/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria novos campos na tabela  (TO6)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT29()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fMDT29INI() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| }
	Local bVerEmp  := {|| UpdVer19()}
	
	NGCriaUpd(cModulo,bPrepar,nVersao,,bVerEmp)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMDT29INI ³Autor ³Jackson Machado        ³ Data ³02/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT29                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT29INI()	

	
	aSX2		 := {}
	aSX3 		 := {}
	aSIX 		 := {}
	aHelp		 := {}
	aSx3Alter := {}
	aSX3 		 := {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

	aAdd (aSX2, {"TO6",Nil,Nil,Nil,Nil,Nil,"TO6_FILIAL+TO6_ACIDEN+TO6_QUESTI+DTOS(TO6_DTREAL)+TO6_QUESTA+TO6_RESPOS"})	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	nOrdem := NGRETORDEM("TO6","TO6_FILIAL+TO6_ACIDEN+TO6_QUESTI+DTOS(TO6_DTREAL)+TO6_QUESTA+TO6_RESPOS",.T.)
	cOrdem := ""
	If Empty(nOrdem)
		cOrdem := NGSIXPROXORD("TO6") //Proximo codigo do indice
	Else
		cOrdem := NGCONVINDICE(nOrdem,"N") //Converte numerico p/ caracter
	Endif
	aAdd(aSix,{"TO6",cOrdem,"TO6_FILIAL+TO6_ACIDEN+TO6_QUESTI+DTOS(TO6_DTREAL)+TO6_QUESTA+TO6_RESPOS","Código + Questionário + Realização + Questão + Resposta","Codigo + Ordem","Codigo + Ordem","S","S"})
	
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 Alter º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	***************************************************
	// -- Alteracao do SX3
	***************************************************
	aSX3Alter := {}	
	aAdd(aSx3Alter,{"TO6","TO6_DESRES","X3_INIBRW","MDT690IBRW()"})
	aAdd(aSx3Alter,{"TO6","TO6_DESRES","X3_TAMANHO",30})
	aAdd(aSx3Alter,{"TO6","TO6_RESPOS","X3_RELACAO"," "})
	aAdd(aSx3Alter,{"TO6","TO6_RESPOS","X3_WHEN","fChgGD690()"})
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼								

aAdd(aSX3,{	'TO6',Nil,'TO6_DESCRI','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Descrição","Descrição","Descrição",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Descrição da resposta","Descrição da resposta","Descrição da resposta",; //Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				' ','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SXB º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
		
	//Help de campos
	aAdd(aHelp,{"TO6_DESCRI",STR0782,,," "}) // "Descrição da resposta"
 
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdVer19  ºAutor  ³Jackson Machado     º Data ³  07/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o UPDMDT19 está aplicado                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³UPDMDT58                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdVer19()
Local aUpd  := {}, i, cUpd:= STR0942+CHR(10)//"Para utilizar este processo é necessário executar a(s) função(ões):"
Local cUpd2 := STR0943+CHR(10)//"Para maiores informações consulte o(s) Boletim(ns) Técnico(s) de número(s):"

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("TO6_RESPOS")
	If !Empty(SX3->X3_VALID)
		aAdd(aUpd,{"UPDMDT05","00000014720/2010"})
	Endif
Endif
If !NGCADICBASE("TMH_COMBO2","D","TMH",.F.)
	aAdd(aUpd,{"UPDMDT19","00000027882/2010"})
Endif

If IsInCallStack("NGCRIAUPD") .AND. !Empty(aUpd)
	For i := 1 To Len(aUpd)
		cUpd += aUpd[i][1]+CHR(10)
		cUpd2 += aUpd[i][1]+": "+aUpd[i][2]+CHR(10)
	Next i
	NGUpdObserv(cUpd+CRLF+; // "Para utilizar este processo é necessário executar a função "
				cUpd2,.F.)// "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
	Return .F.
EndIf
Return .T.
