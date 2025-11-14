#INCLUDE "PROTHEUS.CH"
#INCLUDE "SM5A450.CH" 
#INCLUDE "SDIC.CH"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Codigo construido com base no LOJA040 ³
//³do SIGALOJA                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM5A450   ºAutor  ³Marcelo Custodio    º Data ³  10/28/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geracao ou impressao de borderos                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM5A450()    
Local oDlg
Local oFnt
Local oFnt2
Local oFnt3
Local oGroup      
Local aPerg := {}
Local cPerg := "M5A450"	//Perguntas usadas na geracao do bordero
Local aPerg2 := {}
Local cPerg2 := "M5A452"//Perguntas usadas na impressao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Configura numero sequencial do bordero³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1(cPerg)             
                                   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera Grupo de Perguntas para criacao de bordero³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPerg,{cPerg,"01","Numero do Bordero ?","¨Numero del Bordero ?","Bordero Number ?",       "mvch01","C",6,0,0,"G"," ","mv_par01"," "," "," ","000001"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"02","De Vencimento ?","¨De Vencimiento ?","From Due Date ?",                "mvch02","D",8,0,0,"G"," ","mv_par02"," "," "," ","01/01/2004"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"03","Ate Vencimento ?","¨A Vencimiento ?","To Due Date ?",                  "mvch03","D",8,0,0,"G"," ","mv_par03"," "," "," ","31/12/2005"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"04","Valor Min. Emissao ?","¨Valor Minimo Emision ?","Issue Minimum Val. ?","mvch04","N",17,0,0,"G"," ","mv_par04"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"05","Para o Banco ?","¨Para el Banco ?","To Bank ?",                        "mvch05","C",3,0,0,"G"," ","mv_par05"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA6"})
Aadd(aPerg,{cPerg,"06","Para a Agencia ?","¨Para la Agencia ?","To Branch ?",                  "mvch06","C",5,0,0,"G"," ","mv_par06"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"07","Para a Conta ?","¨Para la Cuenta ?","To Account ?",                    "mvch07","C",10,0,0,"G"," ","mv_par07"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"08","Codigo Adm. ?","¨Codigo Adm. ?","Admin. Code ?",                       "mvch08","C",6,0,0,"G","","mv_par08"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","AA1"})
//Aadd(aPerg,{cPerg,"08","Forma de Pagamento ?","¨Forma de Pago ?","Payment Mode ?",             "mvch08","C",3,0,0,"G"," ","mv_par08"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                                      
//³ mv_par01 - Numero do Bordero  ?                              ³                                                     //ValidaAdm()
//³ mv_par02 - De Data            ?                              ³
//³ mv_par03 - Ate Data           ?                              ³
//³ mv_par04 - Valor Minimo       ?                              ³
//³ mv_par05 - Banco Destino      ?                              ³
//³ mv_par06 - Agencia Destino    ?                              ³
//³ mv_par07 - Conta Destino      ?                              ³
//³ mv_par08 - Forma de Pagamento ?                              ³
//³ mv_par09 - Cod Adm            ?                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    

CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera Grupo de Perguntas para impressao de bordero³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPerg2,{cPerg2,"01","Numero do Bordero ?","¨Numero del Bordero ?","Bordero Number ?",       "mvch01","C",6,0,0,"G"," ","mv_par01"," "," "," ","000001"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                                      
//³ mv_par01 - Numero do Bordero  ?                              ³                                                     //ValidaAdm()
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    

CreateSX1(aPerg2)

cTitulo := STR0001	// "Border“ de T¡tulos"
cText1  := STR0002	// "Este programa processa a gera‡„o do Border“ de T¡tulos. "
cText2  := STR0003	// "Pode-se visualizar ou imprimir um Border“ gerado ou fazer"
cText3  := STR0004	// "a reimpress„o de um Border“ existente."
DEFINE MSDIALOG oDlg TITLE OemtoAnsi(cTitulo) FROM  165,115 TO 315,525 PIXEL
	@ 03, 10 TO 43, 195 LABEL "" OF oDlg  PIXEL
	@ 10, 15 SAY OemToAnsi(cText1) SIZE 150, 8 OF oDlg PIXEL
	@ 20, 15 SAY OemToAnsi(cText2) SIZE 150, 8 OF oDlg PIXEL
	@ 30, 15 SAY OemToAnsi(cText3) SIZE 150, 8 OF oDlg PIXEL
//	DEFINE SBUTTON FROM 50, 112 TYPE 1 ACTION (IIF(Pergunte(cPerg, .T.),{SM5450Borde(cPerg),oDlg:End()},))	ENABLE OF oDlg
	DEFINE SBUTTON FROM 50, 110 TYPE 1 ACTION (IIF(Pergunte(cPerg, .T.),FPagDlg(cPerg),))	ENABLE OF oDlg
	DEFINE SBUTTON FROM 50, 140 TYPE 6 ACTION (IIF(Pergunte(cPerg2, .T.),SM5450Print(cPerg2,.F.),))					ENABLE OF oDlg
	DEFINE SBUTTON FROM 50, 170 TYPE 2 ACTION (oDlg:End())					ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg                                         

Return(NIL)                                     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM5A450   ºAutor  ³Marcelo Custodio    º Data ³  10/28/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera Tela com as formas de pagamento                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 = Grupo de Perguntas                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FPagDlg(cPerg)
Local oDlg
Local oFnt
Local oFnt2
Local oFnt3
Local oGroup      
Local oCbx 	 
Local cFormaPag := "2"   
Local aForma    := LjGetForma()       
Local aFormaS   := {}

//Retira a forma de pagamento "Dinheiro"
AEval(aForma,{|x| if((x[1] != "1"),AAdd(aFormaS,x[1] + "=" + x[2]),)})
              
cTitulo := STR0031// "Forma de Pagamento"
                   
DEFINE MSDIALOG oDlg TITLE OemtoAnsi(cTitulo) FROM  165,115 TO 245,430 PIXEL         
	@ 5, 10 SAY OemToAnsi(cTitulo) SIZE 60, 8 OF oDlg PIXEL
	@ 5,65 MSCOMBOBOX oCbx VAR cFormaPag ITEMS aFormaS Size 88,10 PIXEL         
	DEFINE SBUTTON FROM 25, 93 TYPE 1 ACTION ({SM5450Borde(cPerg,cFormaPag),oDlg:End()})	ENABLE OF oDlg//Gera Bordero de acordo com a forma selecionada
	DEFINE SBUTTON FROM 25, 123 TYPE 2 ACTION (oDlg:End())					ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg                                   
Return              

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³SM5450FiltºAutor  ³Marcelo Custodio    º Data ³  10/28/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza o filtro de acordo com os parametros, e gera um    º±±
±±º          ³ indice temporario                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 = Reimpressao/Geracao de Bordero                     º±±
±±º          ³ ExpC2 = Forma de Pagamento                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SM5450Filt(lPrint,cFormaPag)
Local nIndex, cChave, cCond, cIndex, cCondCli

dbSelectArea("SE1")
RetIndex("SE1")
dbSetOrder(1)
cIndex := CriaTrab(nil,.f.)
cChave := IndexKey()
If lPrint                                               
	cCond := 'E1_NUMBOR == "' + mv_par01 + '"'//Filtra pelo numero em caso de impressao
Else
	cCond := 'E1_CODFORM == "' + AllTrim(cFormaPag) + '" .And. '+;       
				'E1_NUMBOR == "' + Space(Len(SE1->E1_NUMBOR)) + '" .And. '+;
				'DTOS(E1_VENCREA) >= "' + DToS(mv_par02) + '" .And. '+;
				'DTOS(E1_VENCREA) <= "' + DToS(mv_par03) + '" .And. '+;
				'E1_SALDO = E1_VALOR'    

	If (cFormaPag != "2")//Filtra pela administradora se o tipo de pagamento for diferente de cheque
		cCond +=	' .And. E1_PESSOA == "' + mv_par08 + '"'
	EndIf

	If mv_par04 > 0 //Filtra pelo valor minimo
		cCond += ' .And. E1_VALOR >= ' + AllTrim(Str(mv_par04,17,2))
	EndIf

EndIf

// Selecionando Registros...
IndRegua("SE1",cIndex,cChave,,cCond,STR0005)
nIndex := RetIndex("SE1")
dbSelectArea("SE1")
dbSetIndex(cIndex+OrdBagExt())
dbSetOrder(nIndex+1)
DbGoTop()
Return(cIndex)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³SM5450BordeºAutor  ³Marcelo Custodio    º Data ³  10/28/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Transmite os titulos para o bordero e atualiza o arquivo    º±±
±±º          ³ de bordero com as informacoes dos titulos                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 = Grupo de Perguntas                                  º±±
±±º          ³ ExpC2 = Forma de pagamento                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SM5450Borde(cPerg,cFormaPag)

Local cFilTemp
Local nOpcao
Local lOk := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se Existir Este Numero de Bordero, Forca um Novo Numero		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !lOk
	If BorderoOk( .T. )
		lOk := .T.
	EndIf
End

cIndex := SM5450Filt(.F.,cFormaPag)//Filtra os registros

If BOF() .And. EOF()
	Help(" ",1,"RECNO")//Sem registros
Else
	While !EOF()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Transfere t¡tulos para banco 								        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("SE1", .F.)
		SE1->E1_NUMBOR		:= mv_par01
		SE1->E1_DATABOR	:= dDataBase
		SE1->E1_BANCO   	:= mv_par05
		SE1->E1_AGENCIA	:= mv_par06
		SE1->E1_CONTA		:= mv_par07
		MsUnLock()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravando o Bordero no arquivo de doc.p/bco ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SEN")
		RecLock("SEN", .T.)
		SEN->EN_NUMBOR  := mv_par01
 		SEN->EN_DATABOR := dDataBase
		SEN->EN_BANCO := mv_par05
		SEN->EN_AGENCIA := mv_par06
		SEN->EN_CONTA   := mv_par07
		SEN->EN_NUM 	 := SE1->E1_NUM
		SEN->EN_PARCELA := SE1->E1_PARCELA
		SEN->EN_TIPO	 := mv_par08
		SEN->EN_CART	 := "R"  //Recebimento     
		SEN->EN_PESSOA	 := SE1->E1_PESSOA
		SEN->EN_NOME	 := SE1->E1_NOME          
		SEN->EN_SALDO	 := SE1->E1_SALDO
		SEN->EN_TIPOPAG := SE1->E1_CODFORM
		dbCommit()
		MsUnLock()           
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Altera estado do cheque para depositado    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SE1->E1_CODFORM == "2"
			dbSelectArea("SEQ")
			dbSetOrder(2)
			If dbSeek(SE1->E1_SERIE+SE1->E1_NUM)
				RecLock("SEQ",.F.)
				SEQ->EQ_DEPOSIT := "S"
				MsUnLock()
			EndIf
		EndIf


		dbSelectArea("SE1")
		dbSkip()
	End
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o numero do bordero no SX6 para dar continuidade na    ³
	//³ numeracao                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PutMv( "MV_NUMBORC", MV_PAR01 )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se arquivo dever  ser impresso					        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nOpcao := 2
	If MsgNoYes(STR0006)               // Imprime Border“?
		nOpcao := 1
	EndIf
	IF nOpcao == 1
		dbSelectArea("SE1")
		RetIndex("SE1")
		dbSetOrder(1)
		If File(cIndex+OrdBagExt())
			FErase(cIndex+OrdBagExt())
		EndIf
		SM5450Print(cPerg,.T.)
	EndIF
EndIf	
dbSelectArea("SE1")
RetIndex("SE1")
dbSetOrder(1)
If File(cIndex+OrdBagExt())
	FErase(cIndex+OrdBagExt())
EndIf
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³SM5450PrintºAutor  ³Marcelo Custodio    º Data ³  10/28/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Transmite os titulos para o bordero e atualiza o arquivo    º±±
±±º          ³ de bordero com as informacoes dos titulos                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 = Grupo de Perguntas                                  º±±
±±º          ³ ExpC2 = Reimpressao/Geracao de Bordero                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM5450Print(cPerg,lCreate)

LOCAL wnrel
LOCAL cDesc1   := STR0007 // Este relat¢rio ir  imprimir a rela‡„o dos titulos marcados para
LOCAL cDesc2   := STR0008 // serem depositados.
LOCAL cDesc3   := ""
LOCAL lCancela:=.F.

PRIVATE nLastKey := 0

// Rela‡ao de Depositos em Cheques / Rela‡ao de Titulos do Bordero
//PRIVATE titulo   := If(alltrim(mv_par08)="2",STR0011,STR0012)
PRIVATE titulo := ""   

//Verifica o numero do bordero
While ! BorderoOk(.F.)
	If !Pergunte(cPerg, .T.)//Se o numero estiver incorreto, repete a pergunta
		lCancela := .T.
		Return
	EndIf
End

wnrel   := "BORDECHQ"
li 	  := 80
m_pag   := 1            
 
IF !lCreate
	SEN->( dbsetorder(3) ) 
	If SEN->( DbSeek( mv_par01 ) )
		titulo := if(SEN->EN_TIPOPAG == "2",STR0011,STR0012)
	EndIf 
Else
	titulo := If(alltrim(mv_par08)="2",STR0011,STR0012)
EndIf                                                          


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a fun‡„o SETPRINT 					        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint("SM5A450",wnrel,"",@titulo,,,,.F.,"")

If nLastKey = 27
	Set Filter To
	Return
Endif

SetDefault("SE1")

If nLastKey = 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| BordeIm(@lEnd,wnRel)},Titulo)    

EndPrint()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³SM5450PrintºAutor  ³Marcelo Custodio    º Data ³  10/28/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Impressao do bordero                                        º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 = Acao de CodeBlock                                   º±±
±±º          ³ ExpC2 = Titulo do Relatorio                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BordeIm(lEnd,WnRel)

Local cbcont,cbtxt
Local nTotal:=0
Local cIndex
Local lCheque

cbtxt   := SPACE(10)
cbcont  := 0
                 
//Filtra titulos
cIndex := SM5450Filt(.T.)

If ! (BOF() .And. EOF())
	SetRegua(RecCount())   
	lCheque = SE1->E1_CODFORM == "2"//Verifica Forma de Pagamento
	While !EOF()

		If lEnd
			@Prow()+1,0 PSAY cCancel
			Exit
		EndIF

		IncRegua()

		IF li > 55
			IF m_pag != 1
				li++
				@li, 0 PSay REPLICATE("-",74)
			EndIF
			li++
			BorCabec((SE1->E1_CODFORM == "2"))//Imprime Cabecalho
			m_pag++
		EndIF

		li++
		@li, 0 PSay "|"           
		
		If lCheque//Impressao do Bordero de Cheques
			dbSelectArea("SEQ")
			dbSetOrder(2)
			dbSeek(SE1->E1_SERIE+SE1->E1_NUM)
			@li, 3 PSay SEQ->EQ_BANCO+"/"+SEQ->EQ_AGENCIA+"/"+SEQ->EQ_CONTA
			@li,23 PSay "|"
			@li,25 PSay SEQ->EQ_NUMCHEQ
			@li,42 PSay "|"
			@li,44 PSay SEQ->EQ_VENCTO
			@li,54 PSay "|"
			@li,56 PSay SEQ->EQ_VALOR PicTure '@E 999,999,999,999.99'
			dbSelectArea("SE1")
			nTotal+=SEQ->EQ_VALOR
		Else//Impressao do bordero informativo
			@li,4 Psay SE1->E1_NUM+" "+SE1->E1_PARCELA
			@li,17 Psay "|"
			@li,19 Psay SE1->E1_VENCREA
			@li,30 Psay "|"
			@li,32 Psay SE1->E1_VALOR PicTure '@E 999,999,999,999.99'
			@li,54 Psay "|"
			@li,56 Psay SE1->E1_VALOR PicTure '@E 999,999,999,999.99'
			nTotal+=SE1->E1_VALOR
		EndIf
		@li,75 PSay "|"

		dbSkip()
	End

	While li <= 49
		li++           
		if lCheque
			@li, 0 PSay "|"
			@li,23 Psay "|"
			@li,42 Psay "|"
			@li,54 PSay "|"
			@li,75 PSay "|"          
		Else
			@li, 0 PSay "|"
			@li,17 Psay "|"
			@li,30 Psay "|"
			@li,54 PSay "|"
			@li,75 PSay "|"          		
		EndIf
	End

	IF nTotal != 0
		li++
		@li, 0 PSay "|"+REPLICATE("-",74)+"|"
		li++
		@li, 0 PSay STR0014+Transform(nTotal,"@E 999,999,999,999.99")+" |"
		li++
		@li, 0 PSay "|"+REPLICATE("-",74)+"|"
		li+=2
		@li, 0 PSay STR0015 + DTOC(dDataBase)			// "Data: "
		@li,35 PSay STR0016									// "Atenciosamente,"
		li+=2
		@li,35 PSay "____"//SM0->M0_NOMECOM
		li+=3
		@li,35 PSay "____"//REPLICATE("-",Len(Trim(SM0->M0_NOMECOM)))
	EndIF
EndIf
      
Roda()

dbSelectArea("SE1")
RetIndex("SE1")
dbSetOrder(1)
If File(cIndex+OrdBagExt())//Apaga indice temporario
	FErase(cIndex+OrdBagExt())
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³BorCabec   ºAutor  ³Marcelo Custodio    º Data ³  10/28/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Impressao do cabecalho do bordero                           º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 = Verifica se e Bordero de Cheques                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BorCabec(lCheque)
IF m_pag == 1
	If lCheque
		dbSelectArea("SA6")     
		dbSeek(mv_par05+mv_par06+mv_par07)
		@1, 0 PSay STR0017 + A6_NOME									// AO
		@2, 0 PSay STR0018 + mv_par06 + STR0019 + mv_par07		// AGENCIA /  C/C
		@3, 0 PSay ALLTRIM(A6_BAIRRO)+" - "+ALLTRIM(A6_MUN)+" - "+ALLTRIM(SA6->A6_EST)
		@4, 0 PSay STR0020 + mv_par01									// BORDERO NRO.
		@6, 0 PSay STR0021				// Solicitamos proceder os depositos dos cheques abaixo relacionados
		@7, 0 PSay STR0022				// CREDITANDO-NOS os valores correspondentes.
	Else
		dbSelectArea("SEN")     
		dbSetOrder(3)
		dbSeek(mv_par01)
		@1, 0 Psay STR0017 + EN_NOME		// AO
		@4, 0 Psay STR0020 + mv_par01		// BORDERO NRO.
		@6, 0 Psay STR0024				// Solicitamos proceder o recebimento dos boletos abaixo relacionados
		@7, 0 Psay STR0025				// CREDITANDO-NOS os valores correspondentes.
	EndIf
	li:=10
Else
	li:=1
EndIF
If lCheque
	//					|Banco/ Ag. / Conta    | No. do Cheque    | Dt.Cheque |    Valor do Cheque |
	//					| 999/99999/9999999999 | 999999999999999 | dd/dd/dddd | 999,999,999,999.99 |
	@li++, 0 PSay REPLICATE("-",75)
	@li++, 0 PSay STR0026
	@li,   0 PSay "|"+REPLICATE("-",74)+"|"
Else
	//					| Num. Boleto    | Vencimento |    Valor do Boleto    |      Valor Cobrado |
	//					|   999 999999 9 | dd/dd/dddd | 999,999,999,999.99    | 999,999,999,999.99 |
	@li++, 0 Psay REPLICATE("-",75)
	@li++, 0 Psay STR0027
	@li,   0 PSay "|"+REPLICATE("-",74)+"|"
EndIf
dbSelectArea("SE1")
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³BorderoOK  ºAutor  ³Marcelo Custodio    º Data ³  10/28/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o numero do bordero                                  º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 = Verifica se e uma incluisao ou impressao            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BorderoOK(lNew)

Local lRet		:= .T.
Local cNewBor 	:= ""
                
SEN->( dbsetorder(3) ) 
If !( lNew == NIL )
	If lNew
		If SEN->( DbSeek( mv_par01 ) )
			//MV_NUMBORC -> parametro utilizado para controle do numero sequencial do bordero
			cNewBor 	:= Soma1( GetMv( "MV_NUMBORC" ) )
			mv_par01 	:= cNewBor

			PutMv( "MV_NUMBORC", cNewBor )

			lRet 		:= .F.
		EndIf
	Else
		If !(SEN->( DbSeek( mv_par01 ) ))
			Help( " ", 1, "BORD420" )
			lRet := .F.
		EndIf
	EndIf
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Marcelo Custodio    º Data ³  10/28/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava o numero do bordero no SX1                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 = Grupo de Perguntas                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJA040                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1(cPerg)
Local cNumBordero := "" 			// Numero que sera utilizado como o proximo bordero

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca a chave da pergunta que tem o numero do bordero para ajusar a  ³
//³ pergunta com o numero do bordero atual                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX1->( dbSeek( cPerg + "01" ) ) 
	cNumBordero := Soma1( GetMv( "MV_NUMBORC" ) )
	SX1->( RecLock( "SX1", .F. ) )
	SX1->X1_CNT01 := cNumBordero
	SX1->( MsUnlock() )
Endif
                        
Return Nil   
