
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSOLE.CH"
#INCLUDE "COLORS.CH"

#Define  STR0001 "Erro nЦ passagem de parБmetros. Contate o administrador do sistema."
#Define  STR0002 "ImpossМvel estabelecer comunicaГЦo com o Microsoft Word."
#Define  STR0003 "Imprimindo recibo de reembolso..."
#Define  STR0004 "Dados do Reembolso"
#Define  STR0005 "CСdigo"
#Define  STR0006 "Vias"
#Define  STR0007 "Reembolso nЦo encontrado!!"
#Define  STR0008 "Reembolso nЦo esta baixado!!"
#Define  STR0009 "NЦo foi encontrado o arquivo :"

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммммкмммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLSR232     ╨AutorЁMarcos Alves        ╨ Data Ё 19/05/2004  ╨╠╠
╠╠лммммммммммьммммммммммммймммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁFaz a impressao do recibo de reembolso                      ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё SIGAPLS                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function PLSR232(cNumReb)
Local aRegs     := {}
Local nVias		:= 1
Local nOp1		:=0
Local oDlg1
Local lEdita    := cNumReb==Nil // So podera editar o get do reembolso qdo estiver usando a rotina fora do browse

DEFAULT cNumReb:= Space(6)

DEFINE MSDIALOG oDlg1 FROM 05,05 TO 145,250 TITLE STR0004 PIXEL //"Dados do Reembolso"

	@ 005,005 TO 045,105 LABEL "" OF oDlg1 PIXEL
	@ 12,010 SAY STR0005	SIZE 50,7 OF oDlg1 PIXEL //"CСdigo" 
	@ 23,010 MSGET cNumReb      SIZE 50,10 F3 "RBS" OF oDlg1  PIXEL WHEN lEdita  

	@ 12,070 SAY STR0006 SIZE 10,7 OF oDlg1 PIXEL
	@ 23,070 GET nVias SIZE 10,10 OF oDlg1 PIXEL  // "Vias"
	
	DEFINE SBUTTON TYPE 01 FROM 50,050 ENABLE OF oDlg1 PIXEL ACTION (nOp1:=1,oDlg1:End())
	DEFINE SBUTTON TYPE 02 FROM 50,080 ENABLE OF oDlg1 PIXEL ACTION (nOp1:=0,oDlg1:End())

ACTIVATE MSDIALOG oDlg1 CENTERED
If nOp1=0
   Return Nil
EndIf
BKD->(dbSetOrder(2))
BKD->(dbSeek(xFilial("BKD")+cNumReb))

If !empty(cNumReb)
	MsAguarde({|| PLR232Imp(cNumReb,nVias) }, STR0003, "", .T.) //"GeraГЦo do arquivo dos boletos de cobranca"
EndIf	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return


Function PLR232Imp(cNumReb,nVias)
Local aDados	:= {}										// array para armazenar as variaveis e o conteudo para o arq .DOT
Local dDatBaix  := CToD("")									// armazenar a data d baixo do titulo
Local cMvPlsDoc	:= GetNewPar("MV_PLSDOTX", "PLSREEMB.DOT")	// Documento word (.dot) que contem o recibo de reembolso
Local aPL232DOT	:={}  										//array para armazenar o retorno do ponto de entrada

aadd(aPL232DOT,"" )//[1]Contem o nome do arquivo .DOT
aadd(aPL232DOT,0  )//[2]Numero de vias do recibo
aadd(aPL232DOT,{}) //[3]Armazena os campos para os arquivo .DOT

dbSelectArea("BKD")
dbSetOrder(2)
If !dbSeek(xFilial("BKD")+cNumReb)
	MsgStop(STR0007)//"Reembolso nЦo encontrado!!"
	Return Nil
EndIf

If !PlA987Sts(BKD_CHVSE1,1) // funcao criada no fonte PLSA987.PRW
	MsgStop(STR0008) //"Reembolso nЦo esta baixado!!"
	Return Nil
Else
	dDatBaix:= SE1->E1_BAIXA
EndIf	

aadd(aDados,{"cReembolso",BKD->BKD_CODRBS}) 													      //Numero do Reembolso
aadd(aDados,{"cOperadora",AllTrim(Posicione("BA0",1,xFilial("BA0")+BKD->BKD_CODINT,"BA0_NOMINT"))}) //Nome da Operadora
aadd(aDados,{"cValor"    ,Alltrim(Transform(BKD->BKD_VLRREM,"@E 999,999,999.99"))}) 			      // Valor do reembolso
aadd(aDados,{"cValorExt" ,Extenso(BKD->BKD_VLRREM)})									              // Valor do reembolso por extenso
aadd(aDados,{"cNome"     ,Alltrim(Posicione("BK6",3,xFilial("BK6")+BKD->BKD_CODCRE,"BK6_NOME"))})   // Nome 
aadd(aDados,{"cCidade"   ,Alltrim(Posicione("BA0",1,xFilial("BA0")+BKD->BKD_CODINT,"BA0_CIDADE"))}) // Cidade
aadd(aDados,{"cDiaBaixa" ,StrZero(Day(dDatBaix),2)}) 									              // Dia da Baixa
aadd(aDados,{"cMesBaixa" ,MesExtenso( Month(dDatBaix))}) 								              // Mes da Baixa
aadd(aDados,{"cAnoBaixa" ,Str(Year(dDatBaix),4)}) 											          // Ano da Baixa
aadd(aDados,{"cNomeUser"  ,AllTrim(A985Usr(BKD->BKD_CODINT+BKD->BKD_CODEMP+BKD->BKD_MATRIC+BKD->BKD_TIPREG))})    // Nome do Usuario
aadd(aDados,{"cMatricula" ,BKD->BKD_CODINT+BKD->BKD_CODEMP+BKD->BKD_MATRIC+BKD->BKD_TIPREG}) 		  // Matricula

If ExistBlock("PL232DOT")
   aPL232DOT:=U_PL232DOT(	cMvPlsDoc, nVias, aDados)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Valida a passagem de parametros                                       Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ValType(aPL232DOT) <> "A"
		MsgStop(STR0001, ProcName()) //"Erro nЦ recebimento de parБmetros do ponto de entrada PL232DOT. Contate o administrador do sistema."
		Return Nil
	Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Altera do nome do .DOT                                                Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If !Empty(aPL232DOT[1])
    	cMvPlsDoc:=aPL232DOT[1]
    EndIf	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Altera quantidade vias                                                Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If !Empty(aPL232DOT[2])
    	nVias:=aPL232DOT[2]
    EndIf	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Armazena os novos campos inseridos                                    Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aDados	:=aClone(aPL232DOT[3])
Endif						

PLR232ImpDoc( cMvPlsDoc, nVias, aDados )
	    			
Return Nil

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммммкмммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLR232ImpDoc╨AutorЁMarcos Alves        ╨ Data Ё 18/05/2004  ╨╠╠
╠╠лммммммммммьммммммммммммймммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁFaz a impressao recibo de reembolso                         ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё SIGAPLS                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function PLR232ImpDoc( cArqDot, nVias, aDados )
Local hWord
Local nInd
Local cEnvServ  := GetEnvServer()
Local cIniFile  := GetADV97()
Local cPath     := GetPvProfString(cEnvServ,"StartPath","",cIniFile)
Default aDados 	:= {}
Default nVias 	:= 1

cPath += If(right(cPath,1)<>"\","\","")
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Valida a existencia do arquivo a ser impresso                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !File( cPath + cArqDot ) // Verifica a existencia do DOT no ROOTPATH Protheus / Servidor	
	MsgStop( STR0009 + cPath + cArqDot, ProcName()) //"NЦo foi encontrado o arquivo :"
	Return Nil		
Endif

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Valida a passagem de parametros                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ValType(aDados) <> "A"
	MsgStop(STR0001, ProcName()) //"Erro nЦ passagem de parБmetros. Contate o administrador do sistema."
	Return Nil
Endif

If Empty( aDados )
	Return Nil
Endif

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Criando link de comunicacao com o word                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
hWord := OLE_CreateLink()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe ou oculta a janela principal da aplicacao Word                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
OLE_SetProperty( hWord, oleWdVisible, .T. )	

If hWord == "-1"
	MsgBox(STR0002, ProcName()) //"ImpossМvel estabelecer comunicaГЦo com o Microsoft Word."
Endif
		
//Local HandleWord (onde sera criado o arquivo local)
MontaDir("C:\")
		
// Caso encontre arquivo ja gerado na estacao
//com o mesmo nome apaga primeiramente antes de gerar a nova impressao
If File( Alltrim( "C:\" + cArqDot ) )
	Ferase( Alltrim( "C:\" + cArqDot ) )
EndIf
     
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Copia do Server para o Remote, eh necessario para que o wordview e o   Ё
//Ё proprio word possam preparar o arquivo para impressao e ou visualizacaoЁ
//Ё Copia o DOT que esta no ROOTPATH Protheus para o PATH da estacao,      Ё
//Ё por exemplo C:\WORDTMP                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CpyS2T( cPath+cArqDot, "C:\", .T. )
		
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Gerando novo documento do Word na estacao                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
OLE_NewFile( hWord, Alltrim( "C:\"+cArqDot ) )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Deixa a janela do documento visivel ou nao. .T. ou .F. (opcional)     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
OLE_SetProperty( hWord, oleWdVisible, .T. )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ativa ou desativa impressao em segundo plano. (opcional)              Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
OLE_SetProperty( hWord, oleWdPrintBack, .T. )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Essa eh a parte mais importante.                                      Ё
//Ё Gerando variaveis do documento                                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nInd := 1 to Len( aDados )
	OLE_SetDocumentVar(hWord, aDados[nInd,1], aDados[nInd,2] )
Next nInd
		
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualizando a exibicao das variaveis do documento                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
OLE_UpdateFields(hWord)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime o documento.                                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
OLE_PrintFile( hWord, "ALL",,, nVias )
Sleep(2000)	// Espera 2 segundos pra dar tempo de imprimir.

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha o documento.                                                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
OLE_CloseFile( hWord )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha a comunicacao com o Word.                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
OLE_CloseLink( hWord )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Apaga o arquivo de trabalho                                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If File( Alltrim( "C:\" + cArqDot ) )
	Ferase( Alltrim( "C:\" + cArqDot ) )
EndIf

Return Nil

