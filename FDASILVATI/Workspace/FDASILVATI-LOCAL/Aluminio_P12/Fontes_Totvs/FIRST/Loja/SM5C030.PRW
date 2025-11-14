#INCLUDE "PROTHEUS.CH"
#INCLUDE "SM5C030.CH"                                                      
#INCLUDE "SDIC.CH"           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³SM5C030       º Autor ³ Marcelo Custodio   º Data ³  21/01/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Mapa de Vendas - Programa Principal                            º±±
±±º          ³                                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³                         ATUALIZACOES SOFRIDAS                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Function SM5C030
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local titulo         := OemToAnsi(STR0003)//"Mapa de Vendas"
Local nLin           := 80
Local Cabec1         := ""
Local Cabec2         := ""  
Local cPerg          := "M5C030"
Local cArqTmp        := ""	 //Arquivo Temporario
Local aPerg          := {} 
Local aFormaImp      := {}	  

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "SM5C030" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 15
Private aReturn      := { STR0004, 1, STR0005, 1, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "SM5C030" // Coloque aqui o nome do arquivo usado para impressao em disco
                         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica permissao do usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if GetUserID() != "000000" .and. !LJProFile(9)
	MsgStop(OemToAnsi(STR0047) +" "+ AllTrim(cUsuario()) +" "+ OemToAnsi(STR0048))
	return Nil
endif


dbSelectArea("SL1")
dbSetOrder(1)                          


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera Grupo de Perguntas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPerg,{cPerg,"01","Data de  ?","¨De Fecha ?","From date ?",                       "mvch01","D",8,0,0,"G"," ","mv_par01"," "," "," ","01/01/2004"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"02","Data ate ?","¨A Fecha ?","To date ?",                          "mvch02","D",8,0,0,"G"," ","mv_par02"," "," "," ","31/12/2005"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"03","Caixa de ?","¨De Caja ?","From cash register ?",               "mvch03","C",3,0,0,"G"," ","mv_par03"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SLF"})
Aadd(aPerg,{cPerg,"04","Caixa ate ?","¨A Fecha de Venta ?","To Sales Date ?",          "mvch04","C",3,0,0,"G"," ","mv_par04"," "," "," ","ZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SLF"})
Aadd(aPerg,{cPerg,"05","Dinheiro ?","¨Dinero ?","Cash ?",                              "mvch05","N",1,0,0,"C"," ","mv_par05","Sim","Si","Yes",""," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"06","Cheque ?","¨Cheque?","Check ?",                                "mvch06","N",1,0,0,"C"," ","mv_par06","Sim","Si","Yes",""," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"07","Crt de Cred ?","¨Tarj de Cred?","Credit Cards ?",              "mvch07","N",1,0,0,"C"," ","mv_par07","Sim","Si","Yes",""," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"08","Crt de Deb ?","¨Tarj de Deb?","Debit Cards ?",                 "mvch08","N",1,0,0,"C"," ","mv_par08","Sim","Si","Yes",""," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"09","Financiado ?","¨Financiado?","Financed ?",                     "mvch09","N",1,0,0,"C"," ","mv_par09","Sim","Si","Yes",""," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"10","Convenio ?","¨Convenio ?","Convention ?",                      "mvch10","N",1,0,0,"C"," ","mv_par10","Sim","Si","Yes",""," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"11","Vale ?","¨Vale ?","Vouch. ?",                                  "mvch11","N",1,0,2,"C"," ","mv_par11","Sim","Si","Yes",""," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"12","Outro ?","¨Otro ?","Other ?",                                  "mvch12","N",1,0,2,"C"," ","mv_par12","Sim","Si","Yes",""," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"13","Sangria/Troco ?","¨Retiro/Vuelto ?","C. Exhau/Exchange ?",     "mvch13","N",1,0,1,"C"," ","mv_par13","Sim","Si","Yes",""," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
//Aadd(aPerg,{cPerg,"13","Consid devolucao ?","¨Consid devolucion ?","Consider return ?","mvch06","N",1,0,0,"C"," ","mv_par13","Sim","Si","Yes",""," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametros do relatorio: SM5C030³
//³                                ³
//³MV_PAR01 -> Data de            ?³
//³MV_PAR02 -> Data ate           ?³
//³MV_PAR03 -> Caixa de           ?³
//³MV_PAR04 -> Caixa ate          ?³
//³MV_PAR05 -> Dinheiro           ?³      
//³MV_PAR06 -> Cheque             ?³
//³MV_PAR07 -> Cart Cred          ?³
//³MV_PAR08 -> Cart Deb           ?³
//³MV_PAR009 -> Financiado        ?³
//³MV_PAR010 -> Convenio          ?³
//³MV_PAR011 -> Vale              ?³      
//³MV_PAR012 -> Outro             ?³                 
//³MV_PAR013 -> Sangria/Troco     ?³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CreateSX1(aPerg)

Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(NomeProg,@titulo,cPerg,Tamanho,.F.,.T.)

If nLastKey == 27
	Return
EndIf

SetDefault(aReturn,"SL1")

If nLastKey == 27
	Return
EndIf

nTipo := If(aReturn[4]==1,15,18)
                         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida e configura as formas de pagamento                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SM5C030Formas(aFormaImp)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Geracao dos dados para impressao.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({|| SM5C030GeraTmp(cArqTmp,aFormaImp)}, STR0006 ,aFormaImp)//"Aguarde"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do relatorio.                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RptStatus({|| SM5C030Imprime(Cabec1,Cabec2,Titulo,nLin,cArqTmp,aFormaImp) },Titulo)        
	
	EndPrint()
EndIf         

Return  .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³SM5C030Formas º Autor ³ Marcelo Custodio   º Data ³  21/01/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Valida e configura as formas de pagamento selecionadas         º±±
±±º          ³ pelo usuario                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³                         ATUALIZACOES SOFRIDAS                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function SM5C030Formas(aFormaImp)
Local nPict      := "@E 99,999,999.99"//Pict padrão para todas as colunas  
Local cSimbMoeda := "R$"    
Local aFormas    := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Formas de Pagamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aFormas, { cSimbMoeda, "DINHEIRO",nPict,STR0022   })//"Dinheiro"
AAdd( aFormas, { "CH"      , "CHEQUES" ,nPict,STR0023   })//"Cheque"
AAdd( aFormas, { "CC"      , "CARTAO"  ,nPict,STR0024   })//"Cartao"      .
AAdd( aFormas, { "CD"      , "VLRDEBI" ,nPict,STR0029   })//"Debito"       
AAdd( aFormas, { "FI"      , "FINANC"  ,nPict,STR0027   })//"Financiado"
AAdd( aFormas, { "CO"      , "CONVENIO",nPict,STR0025   })//"Convenio"
AAdd( aFormas, { "VA"      , "VALES"   ,nPict,STR0026   })//"Vales"
AAdd( aFormas, { "OU"      , "OUTROS"  ,nPict,STR0028   })//"Outros"


If MV_PAR05 == 1
	nScanForm := aScan( aFormas,{ |ExpA1| ExpA1[1] == "R$" } )
	
	If nScanForm > 0
		AAdd( aFormaImp, aFormas[nScanForm] )
	EndIf
EndIf

If MV_PAR06 == 1
	nScanForm := aScan( aFormas,{ |ExpA1| ExpA1[1] == "CH" } )
	
	If nScanForm > 0
		AAdd( aFormaImp, aFormas[nScanForm] )
	EndIf
EndIf

If MV_PAR07 == 1
	nScanForm := aScan( aFormas,{ |ExpA1| ExpA1[1] == "CC" } )
	
	If nScanForm > 0
		AAdd( aFormaImp, aFormas[nScanForm] )
	EndIf
EndIf

If MV_PAR08 == 1
	nScanForm := aScan( aFormas,{ |ExpA1| ExpA1[1] == "CD" } )
	
	If nScanForm > 0
		AAdd( aFormaImp, aFormas[nScanForm] )
	EndIf
EndIf

If MV_PAR09 == 1
	nScanForm := aScan( aFormas,{ |ExpA1| ExpA1[1] == "FI" } )
	
	If nScanForm > 0
		AAdd( aFormaImp, aFormas[nScanForm] )
	EndIf
EndIf

If MV_PAR10 == 1
	nScanForm := aScan( aFormas,{ |ExpA1| ExpA1[1] == "CO" } )
	
	If nScanForm > 0
		AAdd( aFormaImp, aFormas[nScanForm] )
	EndIf
EndIf

If MV_PAR11 == 1
	nScanForm := aScan( aFormas,{ |ExpA1| ExpA1[1] == "VA" } )
	
	If nScanForm > 0
		AAdd( aFormaImp, aFormas[nScanForm] )
	EndIf
EndIf

If MV_PAR12 == 1
	nScanForm := aScan( aFormas,{ |ExpA1| ExpA1[1] == "OU" } )
	
	If nScanForm > 0
		AAdd( aFormaImp, aFormas[nScanForm] )
	EndIf
EndIf 



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÚA¿
//³Impede a geracao do relatorio se o usuario escolher mais de 7 formas de pagamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÚAÙ
If Empty( aFormaImp ) .Or. Len( aFormaImp ) > 7
	
	If Len( aFormaImp ) > 7
		MsgStop( STR0044 + Alltrim(Str(Len(aFormaImp))) + STR0045 + STR0046 )// "Foram escolhidas " // " formas de pagamento (" // "). Devido ao tamanho do relatório é permitida até 7 formas. Ajuste os parâmetros do relatório."
	Else
		Help(" ",1,"SM5C030001")
	Endif
	
	Return .F.
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³SM5C030GeraTmpº Autor ³ Marcelo Custodio   º Data ³  21/01/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Gera arquivo temporario                                        º±±
±±º          ³                                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³                         ATUALIZACOES SOFRIDAS                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SM5C030GeraTmp(cArqTmp,aFormaImp)
Local cSeekWhile := ""//Chave para Loop
Local cIndSL1    := ""//IndRegua para o SL1
Local cIndSF1    := ""//IndRegua para o SF1
Local cCampoTr   := ""
Local aCampos    := {}//Campos da estrutura DBF
Local aTam       := {}//Retorno da funcao FieldDic para campos DBF
Local aStruTRB   := {}//Array com os campos do TRB do tipo Data e Numerico para o comando TCSetField
Local nValDesc   := 0//Valor do Desconto
Local nValDProp  := 0//Valor do Desconto Proporcional
Local nX
Local nY
Local nDecs      := 2
Local nTotal     := 0
Local nPerc      := 0
Local nRestDiv   := 0
Local aTemp      := {}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando Array aCampos com a estrutura do DBF         		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aCampos, {"LDEV","C",1,0} )

cTam := FieldDic("L1_EMISNF",SD_FSIZE,"SL1")     
AAdd( aCampos, {"DTEMI","D",cTam,0} )

cTam := FieldDic("L1_DOC",SD_FSIZE,"SL1")     
AAdd( aCampos, {"N_FISCAL","C",cTam,0} )
       
cTam := FieldDic("L1_SERIE",SD_FSIZE,"SL1")     
AAdd( aCampos, {"SERIE","C",cTam,0} )

cTam := FieldDic("L1_PESSOA",SD_FSIZE,"SL1")     
AAdd( aCampos, {"CLIENTE","C",cTam,0} )

cTam := FieldDic("A1_NREDUZ",SD_FSIZE,"SA1")     
AAdd( aCampos, {"NOM_CLI","C",cTam,0} )

cTam := FieldDic("L1_VLRTOT",SD_FSIZE,"SL1")     
cTamDec	:= FieldDic("L1_VLRTOT",SD_FDECIMAL,"SL1")
AAdd( aCampos, {"VLRTOT","N",Max(cTam,18),cTamDec} )

cTam := FieldDic("L1_OPERADO",SD_FSIZE,"SL1")     
AAdd( aCampos, {"CAIXA","C",cTam,0} )

cTam := FieldDic("L1_DINHEIR",SD_FSIZE,"SL1")     
cTamDec	:= FieldDic("L1_DINHEIR",SD_FDECIMAL,"SL1")
AAdd( aCampos, {"DINHEIRO","N",Max(cTam,18),cTamDec} )

cTam := FieldDic("L1_CHEQUES",SD_FSIZE,"SL1")     
cTamDec	:= FieldDic("L1_CHEQUES",SD_FDECIMAL,"SL1")
AAdd( aCampos, {"CHEQUES","N",Max(cTam,18),cTamDec} )

cTam := FieldDic("L1_CARTAO",SD_FSIZE,"SL1")     
cTamDec	:= FieldDic("L1_CARTAO",SD_FDECIMAL,"SL1")
AAdd( aCampos, {"CARTAO","N",Max(cTam,18),cTamDec} )

cTam := FieldDic("L1_VLRDEBI",SD_FSIZE,"SL1")     
cTamDec	:= FieldDic("L1_VLRDEBI",SD_FDECIMAL,"SL1")
AAdd( aCampos, {"VLRDEBI","N",Max(cTam,18),cTamDec} )

cTam := FieldDic("L1_CONVENI",SD_FSIZE,"SL1")     
cTamDec	:= FieldDic("L1_CONVENI",SD_FDECIMAL,"SL1")
AAdd( aCampos, {"CONVENIO","N",Max(cTam,18),cTamDec} )

cTam := FieldDic("L1_VALES",SD_FSIZE,"SL1")     
cTamDec	:= FieldDic("L1_VALES",SD_FDECIMAL,"SL1")
AAdd( aCampos, {"VALES","N",Max(cTam,18),cTamDec} )

cTam := FieldDic("L1_FINANC",SD_FSIZE,"SL1")     
cTamDec	:= FieldDic("L1_FINANC",SD_FDECIMAL,"SL1")
AAdd( aCampos, {"FINANC","N",Max(cTam,18),cTamDec} )

cTam := FieldDic("L1_OUTROS",SD_FSIZE,"SL1")     
cTamDec	:= FieldDic("L1_OUTROS",SD_FDECIMAL,"SL1")
AAdd( aCampos, {"OUTROS","N",Max(cTam,18),cTamDec} )

cTam := FieldDic("L1_VLRTOT",SD_FSIZE,"SL1")     
cTamDec	:= FieldDic("L1_VLRTOT",SD_FDECIMAL,"SL1")
AAdd( aCampos, {"DESCON","N",Max(cTam,18),cTamDec} )

cTam   := FieldDic("L1_VLRTOT",SD_FSIZE,"SL1")     
cTamDec:= FieldDic("L1_VLRTOT",SD_FDECIMAL,"SL1")
AAdd( aCampos, {"ACRES","N",Max(cTam,18),cTamDec} )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando estrutura Temporaria                          		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTmp := CriaTrab( aCampos )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definindo um Alias para a estrutura                   		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,,cArqTmp,"TRB", .T., .F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definindo um Indice para o mesmo                      		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "TRB" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indexando arquivos.                                   		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "SA1" )
dbSetOrder( 1 )

dbSelectArea( "SL2" )
dbSetOrder( 1 )

dbSelectArea( "SL1" )
dbSetOrder( 1 )
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Selecionando os registros para filtro no arquivo.     		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "((SL1->L1_TIPO == 'V' .And. !Empty(SL1->L1_DOC)) .Or. (SL1->L1_TIPO == 'P')) .And. "
cQuery += "DtoS(SL1->L1_EMISNF)  >= '"+DtoS(MV_PAR01)+"' .And. DtoS(SL1->L1_EMISNF) <= '"+DtoS(MV_PAR02)+"' .And. "
cQuery += "SL1->L1_OPERADO >= '"+MV_PAR03+"' .And. SL1->L1_OPERADO <= '"+MV_PAR04+"'"

cIndSL1 := CriaTrab( NIL, .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtrando orcamento conforme informacoes do parametro.		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IndRegua("SL1",cIndSL1,IndexKey(),,cQuery)
dbGotop()

ProcRegua( Reccount() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gerando arquivo temporario.                           		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do While !Eof()
	
	IncProc(STR0007)//"Selecionando registros para impressão..."
	
	If ! SA1->( MsSeek( SL1->L1_PESSOA ) )
		dbSkip()
		Loop
	EndIf
	
	dbSelectArea( "SL2" )
	If ! MsSeek( cSeekWhile := SL1->L1_NUM )
		dbSelectArea( "SL1" )
		dbSkip()
		Loop
	EndIf
	
	nValDesc   := 0
	nValDProp  := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Armazenando informacoes de desconto e desc. proporcional.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do While cSeekWhile == L2_NUM .And. !Eof()
		
		nValDesc   += L2_VALDESC
		nValDProp  += L2_DESCPRO
		
		dbSkip()
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravando Arquivo Temporario.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "TRB" )
	RecLock( "TRB", .T. )
	
	Replace LDEV           With " "
	Replace DTEMI          With SL1->L1_EMISNF
	Replace N_FISCAL       With SL1->L1_DOC
	Replace SERIE          With SL1->L1_SERIE
	Replace CLIENTE        With SL1->L1_PESSOA
	Replace NOM_CLI        With SA1->A1_NREDUZ
	Replace VLRTOT         With SL1->L1_VLRTOT
	Replace CAIXA          With SL1->L1_OPERADO
                      
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preenche apenas as formas de pagamento que o usuário selecionou³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aScan( aFormaImp,{ |ExpA1| ExpA1[1] == "R$" } ) > 0
		Replace DINHEIRO       With SL1->L1_DINHEIR
	EndIf
	
	If aScan( aFormaImp,{ |ExpA1| ExpA1[1] == "OU" } ) > 0
		Replace OUTROS         With SL1->L1_OUTROS
	EndIf
	
	If aScan( aFormaImp,{ |ExpA1| ExpA1[1] == "CH" } ) > 0
		Replace CHEQUES        With SL1->L1_CHEQUES
	EndIf
	
	If aScan( aFormaImp,{ |ExpA1| ExpA1[1] == "CC" } ) > 0
		Replace CARTAO         With SL1->L1_CARTAO             
	EndIf
	
	If aScan( aFormaImp,{ |ExpA1| ExpA1[1] == "CD" } ) > 0
		Replace VLRDEBI        With SL1->L1_VLRDEBI
	EndIf
	
	If aScan( aFormaImp,{ |ExpA1| ExpA1[1] == "CO" } ) > 0
		Replace CONVENIO       With SL1->L1_CONVENI            
	EndIf
	
	If aScan( aFormaImp,{ |ExpA1| ExpA1[1] == "VA" } ) > 0
		Replace VALES          With SL1->L1_VALES              
	EndIf
	
	If aScan( aFormaImp,{ |ExpA1| ExpA1[1] == "FI" } ) > 0
		Replace FINANC         With SL1->L1_FINANC             
	EndIf

	Replace ACRES          With SL1->L1_VLRTOT - SL1->L1_VALMERC
	Replace DESCON         With nValDesc + nValDProp

	dbSelectArea( "SL1" )
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apagando indice temporario.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FErase( cIndSL1 + OrdBagExt() )
RetIndex( "SL1" )
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indexando arquivo temporario para emissao do relatorio.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "TRB" )
IndRegua("TRB",cArqTmp,"DtoS(DTEMI) + CAIXA + LDEV")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³SM5C030Imprimeº Autor ³ Marcelo Custodio   º Data ³  21/01/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Montagem e impressao do relatorio.                             º±±
±±º          ³                                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³                         ATUALIZACOES SOFRIDAS                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SM5C030Imprime(Cabec1,Cabec2,Titulo,nLin,cArqTmp,aFormaImp)
Local cCaiAtu   := ""//Caixa utilizada no relatorio
Local uDatAtu   := ""//Data de emissao utilizada no relatorio
Local nX        := ""//Var Auxiliar
Local nScanForm := 0//Posicao da forma de pagamento
Local nMoeda    := 1//Moeda da transacao
Local nTotTrocCx:= 0
Local nTotTrocDt:= 0
Local nTotTrocSn:= 0
Local nVlrTroco := 0
Local nDecs     := 2//Num. de casas decimais da moeda selecionada
Local lDados    := ( TRB->( RecCount() ) != 0 )     
Local nPict     := "@E 99,999,999.99"

Local cSimbMoeda:= "R$"//Simbolo da moeda(Dinheiro)
Local nTroco    := 0//Entradas de Troco
Local nSangria  := 0//Sangrias
Local nPosMoed  := 0//Posicao da moeda

Local aTotCx    := Array(10)//Array Total por caixa
Local aTotDt    := Array(10)//Array Total por data
Local aTotVenda := Array(10)//Array Total Geral
Local aTotGer   := Array(10)//Array Total Geral
Local aSangria  := Array(10)//Armazena as sangrias Sangria

Local aTotCxDev := Array(10)//Array Total Devolucao por caixa
Local aTotDtDev := Array(10)//Array Total Devolucao por data
Local aTotGerDev:= Array(10)//Array Total Devolucao Geral

Local aColunas  := Array(16)//Array com as posicoes das colunas


Local lFirstDev   := .T.//Considera impressao de Devolucao
Local lSubTotCx   := .F.//Define se imprime sub-total para o Caixa         
Local lSubTotVenda:= .F.//Define se imprime sub-total para o Caixa
Local lSubTotDt   := .F.//Define se imprime sub-total para a Data

Local nVlrTot     := 0//Impressao do Valor Total (SL1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametros do relatorio: SM5C030³
//³                                ³
//³MV_PAR01 -> Data de            ?³
//³MV_PAR02 -> Data ate           ?³
//³MV_PAR03 -> Caixa de           ?³
//³MV_PAR04 -> Caixa ate          ?³
//³MV_PAR05 -> Dinheiro           ?³      
//³MV_PAR06 -> Cheque             ?³
//³MV_PAR07 -> Cart Cred          ?³
//³MV_PAR08 -> Cart Deb           ?³
//³MV_PAR009 -> Financiado        ?³
//³MV_PAR010 -> Convenio          ?³
//³MV_PAR011 -> Vale              ?³      
//³MV_PAR012 -> Outro             ?³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Zera estrutura das Arrays para soma dos totais.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFill( aTotCx , 0 )
aFill( aTotDt , 0 )
aFill( aTotGer, 0 )
aFill( aSangria, 0 )
aFill( aTotVenda, 0 )

aFill( aTotCxDev ,0 )
aFill( aTotDtDev ,0 )
aFill( aTotGerDev,0 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicoes das colunas dos relatorios                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Colunas Iniciais
aColunas[01] := 000
aColunas[02] := 004
aColunas[03] := 013
aColunas[04] := 020
aColunas[05] := 024      
aColunas[06] := 031
//Formas de Paagamento
aColunas[07] := 071   
aColunas[08] := 085
aColunas[09] := 099
aColunas[10] := 113
aColunas[11] := 127       
aColunas[12] := 141   
aColunas[13] := 155   
//Desconto/Acrescimo/Total
aColunas[14] := 169      
aColunas[15] := 183
aColunas[16] := 203
 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "TRB" )
dbGotop()
SetRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conceito TRB->lDev                                                  ³
//³ Campo Flag que tem por objetivo, separar os registros de venda e os ³
//³ registros de devolucao, com sua criacao, a query fica unica e o     ³
//³ processamento fica mais rapido                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do Cabecalho do relatorio.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
Cabec1 := PadR(STR0010,04)//"CX. "
Cabec1 += PadR(STR0011,09)//"Data     "
Cabec1 += PadR(STR0012,FieldDic("L1_DOC",SD_FSIZE,"SL1")+1) //"N.Fisc."
Cabec1 += PadR(STR0013,04)//"Ser."
Cabec1 += PadR(STR0016,07)//"Clien. "
Cabec1 += PadR(STR0017,39)//"Nome Cliente"

For nX := 1 To Len( aFormaImp )
	Cabec1 += PadL(aFormaImp[nX][4],14)//Formas de Pagamento
Next nX

For nX := (1 + Len( aFormaImp )) To 7
	Cabec1 += Space(14)
Next nX

Cabec1 += PadL(STR0018,14)//"Desc."
Cabec1 += PadL(STR0019,14)//"Acr."
Cabec1 += PadL(STR0021,20)//"Total"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento do relatorio.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do While !Eof()  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAbortPrint
		@nLin,00 PSAY STR0030//"*** CANCELADO PELO OPERADOR ***"
		Exit
	EndIf
	
	uDatAtu   := TRB->DTEMI //Quebra por data de emissao
	lSubTotDt := .F.
	nTotTrocDt:= 0
	
	Do While !Eof() .And. uDatAtu == TRB->DTEMI
		
		cCaiAtu   := TRB->CAIXA //Quebra por caixa
		lSubTotCx := .F.
		nTotTrocCx:= 0
		
		Do While !Eof() .And. uDatAtu == TRB->DTEMI .And. cCaiAtu == TRB->CAIXA
			
			IncRegua(STR0031)//"Imprimindo, aguarde..."
			lSubTotVenda := .T.			 
			lSubTotCx := (mv_par13 == 1)//Habilita total por caixa se o parametro "Sangria/Troco" estiverem habilitados
			lSubTotDt := .T.
			nTotImps  := 0
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao do cabecalho.                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nLin > 55
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin     := 8
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se LDEV estiver vazio, se trata de orcamentos vendidos              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty( TRB->LDEV )
				lFirstDev := .T.
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Valor total da venda eh a soma dos valores de cada forma de pgto.   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nVlrTot := TRB->DINHEIRO + TRB->CHEQUES + TRB->CARTAO + TRB->CONVENIO
				nVlrTot += TRB->VALES + TRB->FINANC + TRB->OUTROS + TRB->VLRDEBI
				
				SA1->(DBSetOrder(1))
				SA1->(MsSeek(TRB->CLIENTE))
							
				@nLin,aColunas[01] PSAY TRB->CAIXA
				@nLin,aColunas[02] PSAY DtoC(TRB->DTEMI)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Informacoes do Cliente/Nota fiscal                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				@nLin,aColunas[03] PSAY TRB->N_FISCAL
				@nLin,aColunas[04] PSAY TRB->SERIE
				@nLin,aColunas[05] PSAY TRB->CLIENTE
				@nLin,aColunas[06] PSAY TRB->NOM_CLI
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Impressao das formas de pagamento selecionadas no parametro.        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nX := 1 To Len(aFormaImp)
					@nLin,aColunas[nX+6] PSAY Transform( TRB->&(aFormaImp[nX][2]),aFormaImp[nX][3])
				Next nX
							                                        
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Impressao Desconto/Acrescimo/Total³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				@nLin,aColunas[14] PSAY Transform(TRB->DESCON, nPict )
				@nLin,aColunas[15] PSAY Transform(TRB->ACRES , nPict )
				@nLin,aColunas[16] PSAY Transform(nVlrTot    , nPict )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Caso LDEV estiver preenchido se trata de Orcamentos Devolvidos.     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
			Else
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Imprimir indicacao de devolucoes caso for a primeira impressao.     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lFirstDev
					nLin += 1
					@nLin,97 PSAY STR0032//"*************** DEVOLUCOES ***************"
					nLin += 2
					lFirstDev := .F.
				EndIf
				
				nVlrTot := TRB->VLRTOT //Valor total da Devolucao
				
				@nLin,aColunas[01] PSAY TRB->CAIXA
				@nLin,aColunas[02] PSAY DtoC(TRB->DTEMI)
									
				SA1->(DBSetOrder(1))
				SA1->(MsSeek(TRB->CLIENTE))
							
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Informacoes de devolucao                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				@nLin,aColunas[03] PSAY TRB->N_FISCAL
				@nLin,aColunas[04] PSAY TRB->SERIE
				@nLin,aColunas[05] PSAY TRB->CLIENTE
				@nLin,aColunas[06] PSAY TRB->NOM_CLI
				@nLin,aColunas[07] PSAY "             "
				@nLin,aColunas[08] PSAY "             "
				@nLin,aColunas[09] PSAY "             "
				@nLin,aColunas[10] PSAY "             "
				@nLin,aColunas[11] PSAY "             "
				@nLin,aColunas[12] PSAY "             "
				@nLin,aColunas[13] PSAY "             "
				@nLin,aColunas[14] PSAY "          "
				@nLin,aColunas[15] PSAY "          "
				@nLin,aColunas[16] PSAY Transform( nVlrTot      , nPict )
			EndIf
			
			nLin += 1
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Realiza soma dos valores selecionados para impressao de sub totais  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty( TRB->LDEV )
				SM5C030SomCx(@aTotCx,nVlrTot,aFormaImp,nMoeda,nDecs,nTotImps,nVlrTroco)
			Else
				SM5C030SomCx(@aTotCxDev,nVlrTot,aFormaImp,nMoeda,nDecs,nTotImps,nVlrTroco)
			EndIf
			
			dbSkip()
		EndDo     
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exibe valores das vendas por forma de pagamento                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lSubTotVenda 
	
			nLin += 1
			@nLin,00 PSAY STR0049 + cCaiAtu //"S U B  -  T O T A L ---- > Vendas-Caixa: "
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime os totais das formas de pagamento.                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nX := 1 To Len(aFormaImp) //Impressao das formas de pagto
				@nLin,aColunas[ (06 + nX) ] PSAY Transform( (aTotCx[nX]) , nPict )    
			Next nX
			For nX := 8 To 10
				@nLin,aColunas[ (06 + nX) ] PSAY Transform( (aTotCx[nX]) , nPict )     
			Next nX 

			
			nLin += 1
			@nLin,00 PSAY __PrtThinLine() //Linha grafica
			nLin += 2
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Repassa os valores do Caixa para a quebra por Data.                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lSubTotCx//Somente imprime os sub-totais caso haja registros impressos para o Caixa e solicitacao de sangria/trocos
		
			SM5C030SngTr(uDatAtu, uDatAtu, cCaiAtu, cCaiAtu, @aSangria, @nTroco, aFormaImp)//Calcula sangria e troco

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso exista Sangria ou entrada de troco, somar com dinheiro.        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nX := 1 to Len( aSangria )    
				aTotCx[nX] -= aSangria[nX]
			Next nX
				
			If nTroco > 0
				nPosMoed := aScan( aFormaImp,{|x| x[1] == cSimbMoeda} )
				If nPosMoed > 0
					aTotCx[nPosMoed] += nTroco
				EndIf
			EndIf
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua o recalculo do total das formas.                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len( aSangria ) > 0 .Or. nTroco > 0
				aTotCx[10] := 0
				For nX := 1 to Len( aTotCx ) - 1
					If ( ! AllTrim(Str(nX)) $ "8;9" )//-- Adiciona se nao for desconto/Acrescimo.
						aTotCx[10] += aTotCx[nX]
					EndIf
				Next nX
			EndIf
				
			//nLin += 1  
			nSangria := 0 
			@nLin,00 PSAY PadR(STR0042,20)//"Sangria: "
			For nX := 1 To Len(aFormaImp) //Impressao das sangrias
				@nLin,aColunas[ (06 + nX) ] PSAY Transform( aSangria[nX]*(-1) , nPict ) //Multiplica por -1 para exibir valores em negativo
				nSangria += aSangria[nX]*(-1)//Calcula total da Sangria
			Next nX                                                              
			@nLin,aColunas[ 16 ] PSAY Transform( nSangria , nPict )//Total de Sangria
				
			nLin += 1    
			@nLin,00 PSAY PadR(STR0043,20)//"Entrada de Troco: "
			For nX := 1 To Len(aFormaImp) //Impressao da entrada de troco
				If aFormaImp[nX][1] == cSimbMoeda
					@nLin,aColunas[ (06 + nX) ] PSAY Transform( nTroco , nPict )   
				Else
					@nLin,aColunas[ (06 + nX) ] PSAY Transform( 0 , nPict )
				EndIf
			Next nX					
			@nLin,aColunas[ 16 ] PSAY Transform( nTroco , nPict )//Total de Troco 
				
			nLin += 2
			@nLin,00 PSAY STR0033 + cCaiAtu//"S U B  -  T O T A L ---- > Caixa: "
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime os totais das formas de pagamento, considerando sangria/troco³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nX := 1 To Len(aFormaImp) //Impressao das formas de pagto
				@nLin,aColunas[ (06 + nX) ] PSAY Transform( (aTotCx[nX] - aTotCxDev[nX]) , nPict )
			Next nX
			For nX := 8 To 10//Impressao do desconto/acrescimo/total
				@nLin,aColunas[ (06 + nX) ] PSAY Transform( (aTotCx[nX] - aTotCxDev[nX]) , nPict )
			Next nX
				
			nLin += 1
			@nLin,00 PSAY __PrtThinLine() //Linha Grafica
			nLin += 2
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totaliza por Data com base no caixa atual³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 	SM5C030Totaliza(@aTotDt,aTotCx,aFormaImp)
		SM5C030Totaliza(@aTotDtDev,aTotCxDev,aFormaImp)
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Limpa os totais para nova concatenacao.                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aFill( aTotCx , 0 )
		aFill( aTotCxDev , 0 )
		aFill( aSangria, 0 )
		nTroco := 0
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Repasso os valores do Caixa para a quebra por Data.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lSubTotDt //Somente imprime os sub-totais caso haja registros impressos para a Data

		nLin -= 1
		@nLin,00 PSAY STR0034 + DtoC( uDatAtu )  //"S U B  -  T O T A L ---- > Data: "
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime os totais das formas de pagamento.                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(aFormaImp) //Impressao das formas de pagto
			@nLin,aColunas[ (06 + nX) ] PSAY Transform( (aTotDt[nX] - aTotDtDev[nX]) , nPict )
		Next nX
		For nX := 8 To 10
			@nLin,aColunas[ (06 + nX) ] PSAY Transform( (aTotDt[nX] - aTotDtDev[nX]) , nPict )
		Next nX
		
		nLin += 1
		@nLin,00 PSAY __PrtThinLine() //Linha grafica
		
		nLin += 2
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Totaliza geral com base na data atual    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SM5C030Totaliza(@aTotGer,aTotDt,aFormaImp)
	SM5C030Totaliza(@aTotGerDev,aTotDtDev,aFormaImp)        

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpa os totais para nova concatenacao.                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	aFill( aTotDt , 0 )
	aFill( aTotDtDev , 0 )
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se existe registro na base de dados, imprimir o total geral.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lDados 
	nLin -= 1
	@nLin,00 PSAY STR0036//"T O T A L     G E R A L ---- > "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime os totais das formas de pagamento.                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len(aFormaImp) //Impressao das formas de pagto
		@nLin,aColunas[ (06 + nX) ] PSAY Transform( (aTotGer[nX] - aTotGerDev[nX]) , nPict )
	Next nX
	For nX := 8 To 10
		@nLin,aColunas[ (06 + nX) ] PSAY Transform( (aTotGer[nX] - aTotGerDev[nX]) , nPict )
	Next nX
	
	nLin += 1
	@nLin,00 PSAY __PrtFatLine()//Linha grafica grifada !
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Encerra arquivo temporario.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbCloseArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpar os arquivos temporarios       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FErase( cArqTmp + OrdBagExt() )
FErase( cArqTmp + GetDBExtension() )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³SM5C030SomCx  º Autor ³ Marcelo Custodio   º Data ³  21/01/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que realiza a soma dos valores de sub total para o      º±±
±±º          ³ caixa                                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³                         ATUALIZACOES SOFRIDAS                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SM5C030SomCx(aTotCx,nVlrTot,aFormaImp,nMoeda,nDecs,nTotImps,nVlrTroco)
Local nX := 0                    

For nX := 1 to Len( aFormaImp )
	aTotCx[nX] += TRB->&(aFormaImp[nX][2])//Totaliza Formas de Pagamento
Next nX

SA1->(DBSetOrder(1))
SA1->(MsSeek(TRB->CLIENTE))

aTotCx[08] += TRB->DESCON
aTotCx[09] += TRB->ACRES
aTotCx[10] += nVlrTot

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³SM5C030Totalizaº Autor ³ Marcelo Custodio  º Data ³  21/01/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que realiza a soma dos valores de sub total para os      º±±
±±º          ³demais totalizadores (data,total geral)                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³                         ATUALIZACOES SOFRIDAS                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SM5C030Totaliza(aTotWrite,aTotRead,aFormaImp)
Local nX := 0        //Contador

For nX := 1 To Len(aTotWrite)
	aTotWrite[nX] += aTotRead[nX]
Next nX

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³SM5C030Totalizaº Autor ³ Marcelo Custodio  º Data ³  21/01/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retira os valores de sangria e entrada de troco de um          º±±
±±º          ³ determinado periodo.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³                         ATUALIZACOES SOFRIDAS                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM5C030SngTr(dDataDe, dDataAte, cBancoDe, cBancoAte, aSangria, nTroco, aFormaImp)
Local nPosMoed  := 0//Posicao da moeda
Local aArea     := GetArea()     
local cTipoOper := ""//Tipo da operacao de sangria

aRet := Array(2)
AFill( aRet, 0 )

dbSelectArea("SL5")
dbSetOrder(1)
MsSeek(cBancoDe + DToS( dDataDe ), .T. )	// Caixa + Data

While !EOF()
	If !(DToS(L5_EMISSAO) >= DToS(dDataDe) .And. DToS(L5_EMISSAO) <= DToS(dDataAte) .And. L5_CAIXA  >= cBancoDe .And. L5_CAIXA  <= cBancoAte)
		dbSkip()
		Loop
	EndIf
		
	If L5_ENTSAI == "2"//Saida -> Sangria
	   Do Case
	    Case L5_CODFORM = "1"
		     cTipoOper := "R$"  //"Dinheiro   
	    Case L5_CODFORM = "2"
		     cTipoOper := "CH"  //"Cheque"
	    Case L5_CODFORM = "3"
		     cTipoOper := "CC"  //"Cartao Credito"
	    Case L5_CODFORM = "4"
		     cTipoOper := "CD"  //"Cartao Debito"
	    Case L5_CODFORM = "5"
		     cTipoOper := "FI"  //"Financiamento"
	    Case L5_CODFORM = "6"
		     cTipoOper := "CO"  //"Convenio"
	    Case L5_CODFORM = "7"
		     cTipoOper := "VA"  //"Vales"
	    Case L5_CODFORM = "8"
		     cTipoOper := "OU"  //"Outros" 
		End Case                    
		If (nPosMoed := aScan( aFormaImp,{|x| x[1] == cTipoOper} )) > 0//Pesquisa Tipo de Operacao
			aSangria[nPosMoed] += L5_VALOR
		EndIf
	ElseIf L5_ENTSAI == "1" //Entrada -> Entrada de Troco    
		If (nPosMoed := aScan( aFormaImp,{|x| x[1] == "R$"} )) > 0//Verifica se Dinheiro(R$) foi selecionado
			nTroco += L5_VALOR
		EndIf
	EndIf
		
	dbSkip()
		
EndDo

RestArea(aArea)

Return Nil
