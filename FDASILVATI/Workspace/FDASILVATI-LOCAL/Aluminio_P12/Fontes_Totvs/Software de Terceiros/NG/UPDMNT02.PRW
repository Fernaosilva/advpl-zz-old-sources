#Include "Protheus.ch"

#define UPDVERSAO 02

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€" 

#define X3_RESERV_NAOUSADO "€€"
#define X3_RESERV_USADO "şÀ"
#define X3_RESERV_OBRIGAT 'A€'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMNT02 ³ Autor ³ Evaldo Cevinscki Jr.  ³ Data ³18/06/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Rotina p/alteracoes do dicionario e base do MNT              ³±±
±±³          ³Cria campo de tipo de cotador na tabela TT8 - Tanque         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT02()

	Local cModulo := "MNT"
	Local bPrepar := {|| fMNT02INI() }
	Local nVersao := 1
	Local bVerEmp := {|| NGUPDGFR() }
	
	NGCriaUpd(cModulo,bPrepar,nVersao,Nil,bVerEmp)

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fMNT02INI³ Autor ³ Evaldo Cevinscki Jr.  ³ Data ³18/06/2010  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria os novos campos do dicionario                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMNT67                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMNT02INI()  

dbSelectarea("SX2")
dbSetOrder(1)
If dbSeek("ST9")
	cPath := SX2->X2_PATH
	cX2Modo := SX2->X2_MODO
Endif	

aSX2 := {}
aSIX := {}
aSX3 := {}
aSX6 := {}
aSX7 := {}
aSXB := {}
aHelp:= {}
aSx3Alter := {}    

aAdd(aSX2,{"TT8",Nil," "," "," ",cX2Modo,"TT8_FILIAL+TT8_CODBEM+TT8_CODCOM+TT8_TPCONT"})

aAdd(aSx3Alter,{"TT8","TT8_CODCOM","X3_VALID","EXISTCPO('TQM',M->TT8_CODCOM)"})

aAdd(aSix,{"TT8","1","TT8_FILIAL+TT8_CODBEM+TT8_CODCOM+TT8_TPCONT",;
                     "Bem+Combustivel+Tip.Contador",;
                     "Bien+Combustible+Tip.Contador",;
                     "Asset+Fuel+Tip.Contador",;
                     "S","   "," "})


If NGCADICBASE('TT8_CODCOM','A','TT8',.F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclusao de campos da tabela TT8³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aSX3,{	"TT8",Nil,"TT8_TPCONT","C",1,0,;			//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				  	"Tip.Contador","Tip.Contador","Tip.Contador",;  		//Tit. Port.,Tit.Esp.,Tit.Ing.  
				  	"Tipo  de Contador","Tipo  de Contador","Tipo  de Contador",;		//Desc. Port.,Desc.Esp.,Desc.Ing. 
					"@!",;				 						//Picture
					"MNT080TQOK(2) .And. PERTENCE('12')" ,;							//Valid
					X3_EMUSO_USADO,;                  					//Usado
					" " ,;                  					//Relacao
					" ",1,X3_RESERV_OBRIGAT," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
	 				"S","N","A","R"," ",;						//Propri,Browse,Visual,Context,Obrigat
					" ",;						        		//VldUser
					"1=Primeiro;2=Segundo","1=Primeiro;2=Segundo","1=Primeiro;2=Segundo",;	//Box Port.,Box Esp.,Box Ing.
					" "," "," "," "," "	})	  			  		//PictVar,When,Ini BRW,GRP SXG,Folder
EndIf

aAdd(aHelp,{"TT8_TPCONT","Indica o tipo de contador relacionado a média de consumo de combustivel. 1=Primeiro;2=Segundo",Nil,Nil})

Return Nil