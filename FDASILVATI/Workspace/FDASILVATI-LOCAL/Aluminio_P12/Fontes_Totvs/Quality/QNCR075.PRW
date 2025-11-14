
#INCLUDE "QNCR075.ch"
#INCLUDE "Protheus.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QNCR075  ³ Autor ³ Leandro S. Sabino     ³ Data ³ 07/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio Log de Transferencia  			                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Obs:      ³ (Versao Relatorio Personalizavel) 		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQNC	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function QNCR075()
Local oReport
Private cPerg   := "QIG075"


AjusteSx1()

If FindFunction("TRepInUse") .And. TRepInUse()
	Pergunte(cPerg,.F.) 
    oReport := ReportDef()   
    oReport:PrintDialog()
Else
    Return QNCR075R3() //Executa versão anterior do fonte
EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef()   ³ Autor ³ Leandro Sabino   ³ Data ³ 07/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montar a secao				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQNC                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local oReport                                             
Local oSection0 
Local oSection1 

oReport   := TReport():New("QNCR075",OemToAnsi(STR0001),cPerg,{|oReport| PrintReport(oReport)},OemToAnsi(STR0002)+OemToAnsi(STR0003))
oReport:SetLandscape()
//"Lista de Transferencia das Pendencias FNC e/ou Planos e Etapas"
//"Este programa ir  imprimir uma rela‡ao de transferencias"
//"de acordo com os parƒmetros definidos pelo usu rio."

oSection0 := TRSection():New(oReport,OemToAnsi(STR0001),{"QIG"}) 
oSection1 := TRSection():New(oSection0,OemToAnsi(STR0001),{"QIG"}) 
oSection0:SetEdit(.F.)
oSection1:SetEdit(.F.)

Return oReport


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrintReport   ³ Autor ³ Leandro Sabino   ³ Data ³ 07/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprimir os campos do relatorio                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrintReport(ExpO1)  	     	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQNC                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PrintReport( oReport )
Local oSection0  := oReport:Section(1)
Local oSection1  := oReport:Section(1):Section(1)
Local atppend    := {}
Local lData      := .T.
Local cFiltro 


MakeAdvplExpr(cPerg)
              
DbSelectarea("QIG")
DbSetOrder(1)

cFiltro:= 'QIG->QIG_FILIAL =="'  +xFilial("QIG")+'" .And. '
cFiltro+= 'QIG->QIG_FNC    >= "' +mv_par01+'" .And. QIG->QIG_FNC    <= "' +mv_par02+'" .And. '
cFiltro+= 'QIG->QIG_REVFNC >= "' +mv_par03+'" .And. QIG->QIG_REVFNC <= "' +mv_par04+'" .And. '
cFiltro+= 'QIG->QIG_CODIGO >= "' +mv_par05+'" .And. QIG->QIG_CODIGO <= "' +mv_par06+'" .And. '
cFiltro+= 'QIG->QIG_REVCOD >= "' +mv_par07+'" .And. QIG->QIG_REVCOD <= "' +mv_par08+'" .And. '                      
cFiltro+= 'QIG->QIG_FILDE  >= "' +mv_par09+'" .And. QIG->QIG_MATDE  >= "' +mv_par10+'" .And. '
cFiltro+= 'QIG->QIG_FILDE  <= "' +mv_par11+'" .And. QIG->QIG_MATDE  <= "' +mv_par12+'" .And. '		  
cFiltro+= 'QIG->QIG_FILPAR >= "' +mv_par13+'" .And. QIG->QIG_MATPAR >= "' +mv_par14+'" .And. '
cFiltro+= 'QIG->QIG_FILPAR <= "' +mv_par15+'" .And. QIG->QIG_MATPAR <= "' +mv_par16+'" .And. '
cFiltro+= 'DTOS(QIG->QIG_DTTRAN) >= "'+DTOS(mv_par17)+'" .And. DTOS(QIG->QIG_DTTRAN) <= "'+DTOS(mv_par18)+'"'

cKey:= 'QIG->QIG_FILIAL+DTOS(QIG->QIG_DTTRAN)+QIG->QIG_SEQTRF'

oSection1:SetFilter(cFiltro) 

QNCCBOX("QIG_TPPEND",@atppend)

oSection0:Init()
oSection0:PrintLine()

While !oReport:Cancel() .And. QIG->(!Eof())  
	If lData 
		oReport:PrintText(Alltrim(RetTitle("QIG_DTTRAN"))+STR0007+dtoc(mv_par17)+STR0008+dtoc(mv_par18)) //### //": De "###" até "
		lData := .F.
	Endif           
	
	oSection1:Init()
	oReport:SkipLine(1) 
	oReport:FatLine()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³TIPO Data de Transferencia - Sequencia   	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF !EMPTY(QIG->QIG_FNC)																	 
		oReport:PrintText(Alltrim(RetTitle("QIG_FNC"))+": "+Alltrim(TransForm(QIG->QIG_FNC,"@R ###########/####"))+"   "+Alltrim(RetTitle("QIG_DTTRAN"))+"-"+Alltrim(RetTitle("QIG_SEQTRF"))+": "+DToC(QIG->QIG_DTTRAN)+' - '+QIG->QIG_SEQTRF,oReport:Row(),025) 
	ELSEIF !EMPTY(QIG->QIG_CODIGO) .AND. EMPTY(QIG->QIG_TPACAO)
		oReport:SkipLine(1) 
		oReport:PrintText(Alltrim(RetTitle("QIG_CODIG"))+": "+Alltrim(TransForm(QIG->QIG_CODIGO,"@R ###########/####"))+"   "+Alltrim(RetTitle("QIG_DTTRAN"))+"-"+Alltrim(RetTitle("QIG_SEQTRF"))+": "+DToC(QIG->QIG_DTTRAN)+' - '+QIG->QIG_SEQTRF,oReport:Row(),025) 
	ELSE
		oReport:SkipLine(1) 
		oReport:PrintText(Alltrim(RetTitle("QIG_CODIG"))+": "+Alltrim(TransForm(QIG->QIG_CODIGO,"@R ###########/####"))+"   "+Alltrim(RetTitle("QIG_DTTRAN"))+"-"+Alltrim(RetTitle("QIG_SEQTRF"))+": "+DToC(QIG->QIG_DTTRAN)+' - '+QIG->QIG_SEQTRF,oReport:Row(),025) 
		oReport:SkipLine(1)	
		oReport:PrintText(Alltrim(RetTitle("QIG_TPACAO"))+": "+Alltrim(QIG->QIG_TPACAO)+" - "+FQNCDTPACAO(QIG->QIG_TPACAO),oReport:Row(),025) 
	ENDIF	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tipo de Transferencia  Responsavel pela Transferencia   Motivo da Transferencia	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:SkipLine(1) 
	oReport:PrintText(Alltrim(RetTitle("QIG_TPPEND"))+": "+atppend[VAL(QIG->QIG_TPPEND)],oReport:Row(),025) 
	oReport:SkipLine(1) 
	oReport:PrintText(Alltrim(RetTitle("QIG_MATRES"))+": "+QIG->QIG_FILRES+" - "+QIG->QIG_MATRES+" "+Alltrim(QA_NUSR(QIG->QIG_FILRES,QIG->QIG_MATRES))+"            "+Alltrim(RetTitle("QIG_MOTIVO"))+": "+QIG->QIG_MOTIVO,oReport:Row(),025) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Usuario Origem                 				                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	oReport:SkipLine(1) 
	oReport:PrintText(Alltrim(RetTitle("QIG_MATDE"))+": "+QIG->QIG_FILDE +" - "+QIG->QIG_MATDE+" "+Alltrim(QA_NUSR(QIG->QIG_FILDE,QIG->QIG_MATDE)),oReport:Row(),025) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Usuario Destino                				   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	oReport:SkipLine(1) 
	oReport:PrintText(Alltrim(RetTitle("QIG_MATPAR"))+": "+QIG->QIG_FILPAR +" - "+QIG->QIG_MATPAR+" "+Alltrim(QA_NUSR(QIG->QIG_FILPAR,QIG->QIG_MATPAR)),oReport:Row(),025) 
	oReport:SkipLine(1)	
	oReport:FatLine()

	oSection1:PrintLine()	

	QIG->(DbSkip())
	
	oSection1:Finish()
Enddo
oSection0:Finish()
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡ao    ³ QNCR075R3º Autor ³ Telso Carneiro     º Data ³ 14/10/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio Log de Transferencia                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QNCR075()                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function QNCR075R3()

Local cTitulo   := OemToAnsi(STR0001) // "Lista de Transferência das Pendencias FNC e/ou Planos e Etapas" 
Local cDesc1    := OemToAnsi(STR0002) //  //"Este programa ir  imprimir uma rela‡ao de transferencias"
Local cDesc2    := OemToAnsi(STR0003) //  //"de acordo com os parƒmetros definidos pelo usu rio."
Local cString   := "QIG"
Local wnrel     := "QNCR075"
Local Tamanho   := "M"

Private cPerg   := "QIG075"
Private aReturn  := {STR0004, 1, STR0005, 1, 2, 1, '', 1}  //### //"Zebrado"###"Administracao"
Private nLastKey:= 0
Private INCLUI  := .F.	// Colocada para utilizar as funcoes

If ! ChkFile("QIG")
	Return             
Endif            


Pergunte(cPerg,.F.)

wnrel := AllTrim(SetPrint(cString,wnrel,cPerg,ctitulo,cDesc1,cDesc2,"",.F.,,,Tamanho))

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

RptStatus({|lEnd| QNCR075Imp(@lEnd,ctitulo,wnRel,tamanho)},ctitulo)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³QNCR075Imp³ Autor ³ Telso Carneiro		³ Data ³14/10/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QNCR075Imp(ExpL1,ExpC1,ExpC2,ExpC3)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QNCR075                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QNCR075Imp(lEnd,ctitulo,wnRel,tamanho)

Local cCabec1  := ""
Local cCabec2  := ""
Local cbtxt    := SPACE(10)
Local nTipo		:= GetMV("MV_COMP")
Local cbcont   := 0
Local cIndex1  := CriaTrab(Nil,.F.) // Cria Indice Condicional nos arquivos utilizados
Local cFiltro  := ""
Local cKey     := ""
Local atppend  := {}

DbSelectarea("QIG")
DbSetOrder(1)

cFiltro:= 'QIG->QIG_FILIAL =="'  +xFilial("QIG")+'" .And. '
cFiltro+= 'QIG->QIG_FNC    >= "' +mv_par01+'" .And. QIG->QIG_FNC    <= "' +mv_par02+'" .And. '
cFiltro+= 'QIG->QIG_REVFNC >= "' +mv_par03+'" .And. QIG->QIG_REVFNC <= "' +mv_par04+'" .And. '
cFiltro+= 'QIG->QIG_CODIGO >= "' +mv_par05+'" .And. QIG->QIG_CODIGO <= "' +mv_par06+'" .And. '
cFiltro+= 'QIG->QIG_REVCOD >= "' +mv_par07+'" .And. QIG->QIG_REVCOD <= "' +mv_par08+'" .And. '                      
cFiltro+= 'QIG->QIG_FILDE  >= "' +mv_par09+'" .And. QIG->QIG_MATDE  >= "' +mv_par10+'" .And. '
cFiltro+= 'QIG->QIG_FILDE  <= "' +mv_par11+'" .And. QIG->QIG_MATDE  <= "' +mv_par12+'" .And. '		  
cFiltro+= 'QIG->QIG_FILPAR >= "' +mv_par13+'" .And. QIG->QIG_MATPAR >= "' +mv_par14+'" .And. '
cFiltro+= 'QIG->QIG_FILPAR <= "' +mv_par15+'" .And. QIG->QIG_MATPAR <= "' +mv_par16+'" .And. '
cFiltro+= 'DTOS(QIG->QIG_DTTRAN) >= "'+DTOS(mv_par17)+'" .And. DTOS(QIG->QIG_DTTRAN) <= "'+DTOS(mv_par18)+'"'

cKey:= 'QIG->QIG_FILIAL+DTOS(QIG->QIG_DTTRAN)+QIG->QIG_SEQTRF'

IndRegua("QIG",cIndex1,cKey,,cFiltro,OemToAnsi(STR0006)) //  //"Selecionando Registros.."

Li     := 80
m_Pag  := 1

QIG->(DbSeek(xFilial("QIG")))
SetRegua(RecCount()) // Total de Elementos da Regua

cCabec1  := OemToAnsi(Alltrim(RetTitle("QIG_DTTRAN"))+STR0007+dtoc(mv_par17)+STR0008+dtoc(mv_par18)) //### //": De "###" até "
QNCCBOX("QIG_TPPEND",@atppend)

While QIG->(!Eof())
	If lEnd
		Li++
		@ PROW()+1,001 PSAY OemToAnsi(STR0009) //  //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	If Li > 60
		Cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
	EndIf
	
	@ Li,000 PSay __PrtFatLine()
	Li++
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³TIPO Data de Transferencia - Sequencia   	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF !EMPTY(QIG->QIG_FNC)
		@ Li,000 PSay Alltrim(RetTitle("QIG_FNC"))+": "+Alltrim(TransForm(QIG->QIG_FNC,"@R ###########/####"))+"   "+Alltrim(RetTitle("QIG_DTTRAN"))+"-"+Alltrim(RetTitle("QIG_SEQTRF"))+": "+DToC(QIG->QIG_DTTRAN)+' - '+QIG->QIG_SEQTRF
	ELSEIF !EMPTY(QIG->QIG_CODIGO) .AND. EMPTY(QIG->QIG_TPACAO)
		@ Li,000 PSay Alltrim(RetTitle("QIG_CODIG"))+": "+Alltrim(TransForm(QIG->QIG_CODIGO,"@R ###########/####"))+"   "+Alltrim(RetTitle("QIG_DTTRAN"))+"-"+Alltrim(RetTitle("QIG_SEQTRF"))+": "+DToC(QIG->QIG_DTTRAN)+' - '+QIG->QIG_SEQTRF
	ELSE
		@ Li,000 PSay Alltrim(RetTitle("QIG_CODIG"))+": "+Alltrim(TransForm(QIG->QIG_CODIGO,"@R ###########/####"))+"   "+Alltrim(RetTitle("QIG_DTTRAN"))+"-"+Alltrim(RetTitle("QIG_SEQTRF"))+": "+DToC(QIG->QIG_DTTRAN)+' - '+QIG->QIG_SEQTRF
		Li++
		@ Li,000 PSay Alltrim(RetTitle("QIG_TPACAO"))+": "+Alltrim(QIG->QIG_TPACAO)+" - "+FQNCDTPACAO(QIG->QIG_TPACAO)
	ENDIF	
	Li++

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tipo de Transferencia  Responsavel pela Transferencia   Motivo da Transferencia	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ Li,000 PSay Alltrim(RetTitle("QIG_TPPEND"))+": "+atppend[VAL(QIG->QIG_TPPEND)]
	@ Li,028 PSay Alltrim(RetTitle("QIG_MATRES"))+": "+QIG->QIG_FILRES+" - "+QIG->QIG_MATRES+" "+Alltrim(QA_NUSR(QIG->QIG_FILRES,QIG->QIG_MATRES))+"            "+Alltrim(RetTitle("QIG_MOTIVO"))+": "+QIG->QIG_MOTIVO	
	Li++
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Usuario Origem                 				   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ Li,000 PSay Alltrim(RetTitle("QIG_MATDE"))+": "+QIG->QIG_FILDE +" - "+QIG->QIG_MATDE+" "+Alltrim(QA_NUSR(QIG->QIG_FILDE,QIG->QIG_MATDE))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Usuario Destino                				   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ Li,062 PSay Alltrim(RetTitle("QIG_MATPAR"))+": "+QIG->QIG_FILPAR +" - "+QIG->QIG_MATPAR+" "+Alltrim(QA_NUSR(QIG->QIG_FILPAR,QIG->QIG_MATPAR))
	Li++
	
	@ Li,000 PSay __PrtThinLine()
	Li++
	
	QIG->(DbSkip())
	
EndDo

If Li != 80
	Roda(cbcont,cbtxt,tamanho)
EndIf

RetIndex("QIG")
Set Filter to

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indice de trabalho                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndex1 += OrdBagExt()
Delete File &(cIndex1)

Set Device To Screen

If aReturn[5] = 1
	Set Printer TO
	DbCommitAll()
	Ourspool(wnrel)
Endif
MS_FLUSH()

Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjusteSx1 ºAutor  ³Leandro Sabino      º Data ³  22/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclusao de F3 									          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QNCR075                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjusteSx1()
Local aPesq := {}
Local nI    := 0
Local aArea := GetArea()

dbSelectArea("SXB")
dbSetOrder(1)

If !(SXB->(DbSeek("QI21  ")))

	Aadd(aPesq,{"QI21  "  ,"1" ,"01" ,"DB" ,"Nao Conformidades"    ,"No Conformidades"     ," Non Conformance"    ,"QI2"                  })
	Aadd(aPesq,{"QI21  "  ,"2" ,"01" ,"02" ,"CódigoRevisao"        ,"CodigoRevision"       ,"CodeRevision"        ,""                     })
	Aadd(aPesq,{"QI21  "  ,"4" ,"01" ,"01" ,"Código"               ,"Codigo"               ,"Code"                ,"QI2->QI2_FNC"         })
	Aadd(aPesq,{"QI21  "  ,"4" ,"01" ,"02" ,"Revisao"              ,"Revision"             ,"Revision"            ,"QI2->QI2_REV"         })
	Aadd(aPesq,{"QI21  "  ,"4" ,"01" ,"03" ,"Descrição Resumida"   ,"Descripcion Resumida" ,"Description Summary" ,"QI2->QI2_DESCR"       })
	Aadd(aPesq,{"QI21  "  ,"5" ,"01" , ""  ,""                     ,""                     ,""                    ,"QI2->QI2_FNC"         })
	Aadd(aPesq,{"QI21  "  ,"6" ,"01" , ""  ,""                     ,""                     ,""                    ,"QI2->QI2_OBSOL=='N'"  })

	For nI := 1 To Len(aPesq)
		RecLock("SXB",.T.)
		SXB->XB_ALIAS	:= aPesq[nI,1]
		SXB->XB_TIPO 	:= aPesq[nI,2]
		SXB->XB_SEQ    	:= aPesq[nI,3]
		SXB->XB_COLUNA  := aPesq[nI,4]
		SXB->XB_DESCRI	:= aPesq[nI,5]
		SXB->XB_DESCSPA	:= aPesq[nI,6]
		SXB->XB_DESCENG := aPesq[nI,7]
		SXB->XB_CONTEM	:= aPesq[nI,8]
		MsUnlock()
	Next
EndIf

If !(SXB->(DbSeek("QI31  ")))

	Aadd(aPesq,{"QI31  "  ,"1" ,"01" ,"DB" ,"Acao Corretiva","Accion Correctiva","Correc.Action","QI3"                })
	Aadd(aPesq,{"QI31  "  ,"2" ,"01" ,"01" ,"CódigoRevisao" ,"Codigo Revision"  ,"Rev.Code"     ,""                   })
	Aadd(aPesq,{"QI31  "  ,"4" ,"01" ,"01" ,"Código"        ,"Codigo"           ,"Code"         ,"QI3->QI3_CODIGO"    })
	Aadd(aPesq,{"QI31  "  ,"4" ,"01" ,"02" ,"Revisao"       ,"Revision"         ,"Revision"     ,"QI3->QI3_REV"       })
	Aadd(aPesq,{"QI31  "  ,"4" ,"01" ,"03" ,"Data Abertura" ,"Fecha Apertura"   ,"Opening Date" ,"QI3->QI3_ABERTU"    })
	Aadd(aPesq,{"QI31  "  ,"5" ,"01" ,""   ,""              ,""                 ,""             ,"QI3->QI3_CODIGO"    })
	Aadd(aPesq,{"QI31  "  ,"6" ,"01" ,""   ,""              ,""                 ,""             ,"QI3->QI3_OBSOL=='N'"})


	For nI := 1 To Len(aPesq)
		RecLock("SXB",.T.)
		SXB->XB_ALIAS	:= aPesq[nI,1]
		SXB->XB_TIPO 	:= aPesq[nI,2]
		SXB->XB_SEQ    	:= aPesq[nI,3]
		SXB->XB_COLUNA  := aPesq[nI,4]
		SXB->XB_DESCRI	:= aPesq[nI,5]
		SXB->XB_DESCSPA	:= aPesq[nI,6]
		SXB->XB_DESCENG := aPesq[nI,7]
		SXB->XB_CONTEM	:= aPesq[nI,8]
		MsUnlock()
	Next
EndIf

If (SX1->(DbSeek("QIG075"+"01")))
	If Alltrim(SX1->X1_F3) <> "QI21  "
		RecLock("SX1",.F.)
		Replace SX1->X1_F3 With "QI21  "
		MsUnlock()
	Endif	
Endif  

If (SX1->(DbSeek("QIG075    "+"01")))
	If SX1->X1_TAMANHO <> 15
		RecLock("SX1",.F.)
		Replace SX1->X1_TAMANHO With 15
		MsUnlock()
	Endif	
Endif

If (SX1->(DbSeek("QIG075"+"02")))
	If Alltrim(SX1->X1_F3) <> "QI21  "
		RecLock("SX1",.F.)
		Replace SX1->X1_F3 With "QI21  "
		MsUnlock()
	Endif	
Endif  

If (SX1->(DbSeek("QIG075    "+"02")))
	If SX1->X1_TAMANHO <> 15
		RecLock("SX1",.F.)
		Replace SX1->X1_TAMANHO With 15
		MsUnlock()
	Endif	
Endif

If (SX1->(DbSeek("QIG075"+"05")) )
	If Alltrim(SX1->X1_F3) <> "QI31  "
	     RecLock("SX1",.F.)
		 Replace SX1->X1_F3 With "QI31  "
		 MsUnlock()        
	Endif		 
Endif 

If (SX1->(DbSeek("QIG075    "+"05")))
	If SX1->X1_TAMANHO <> 15
		RecLock("SX1",.F.)
		Replace SX1->X1_TAMANHO With 15
		MsUnlock()
	Endif	
Endif  

If (SX1->(DbSeek("QIG075    "+"06")))
	If SX1->X1_TAMANHO <> 15
		RecLock("SX1",.F.)
		Replace SX1->X1_TAMANHO With 15
		MsUnlock()
	Endif	
Endif

If (SX1->(DbSeek("QIG075"+"06")) )
	If Alltrim(SX1->X1_F3) <> "QI31  "
	     RecLock("SX1",.F.)
		 Replace SX1->X1_F3 With "QI31  "
		 MsUnlock()        
	Endif		 
	If Upper(Alltrim(SX1->X1_VAR01)) <> "MV_PAR06"
		While SX1->(!EOF()) .And. SX1->X1_GRUPO == "QIG075    "
			RecLock("SX1",.F.)
			dbDelete()
			MsUnLock()
			SX1->(DbSkip())
		Enddo
		PutSx1(cPerg,"06","Codigo Ação   Ate ?","Codigo Ação   Ate ?","Codigo Ação   Ate ?","mv_ch6","C",15,0,0,"G","NaoVazio() .And. mv_par06>=mv_par05",""   ," ","N","mv_par06")
		PutSx1(cPerg,"07","Revisao Ação   De ?","Revisao Ação   De ?","Revisao Ação   De ?","mv_ch7","C",2 ,0,0,"G"," "         						  ,""   ," ","N","mv_par07")
		PutSx1(cPerg,"08","Revisao Ação  Ate ?","Revisao Ação  Ate ?","Revisao Ação  Ate ?","mv_ch8","C",2 ,0,0,"G","NaoVazio() .And. mv_par08>=mv_par07",""   ," ","N","mv_par08")
		PutSx1(cPerg,"09","Filial(DE) De ?"    ,"Filial(DE) De ?"    ,"Filial(DE) De ?"    ,"mv_ch9","C",2 ,0,0,"G"," "         						  ,"SM0"," ","N","mv_par09")
		PutSx1(cPerg,"10","Matricula(DE) De ?" ,"Matricula(DE)  De ?","Filial(DE) De ?"    ,"mv_chA","C",10,0,0,"G"," "         						  ,"QAA"," ","N","mv_par10")
		PutSx1(cPerg,"11","Filial(DE) Ate ?"   ,"Filial(DE) Ate ?"   ,"Filial(DE) Ate ?"   ,"mv_chB","C",2 ,0,0,"G","NaoVazio() .And. mv_par11>=mv_par09","SM0"," ","N","mv_par11")
		PutSx1(cPerg,"12","Matricula(DE) Ate ?","Matricula(DE) Ate ?","Matricula(DE) Ate ?","mv_chC","C",10,0,0,"G","NaoVazio() .And. mv_par12>=mv_par10","QAA"," ","N","mv_par12")
		PutSx1(cPerg,"13","Filial(PARA) De ?"  ,"Filial(PARA) De ?"  ,"Filial(PARA) De ?"  ,"mv_chD","C",2 ,0,0,"G"," "         						  ,"SM0"," ","N","mv_par13")
		PutSx1(cPerg,"14","Matricula(PARA)De ?","Matricula(PARA)De ?","Matricula(PARA)De ?","mv_chE","C",10,0,0,"G"," "         						  ,"QAA"," ","N","mv_par14")
		PutSx1(cPerg,"15","Filial(PARA) Ate ?" ,"Filial(PARA) Ate ?" ,"Filial(PARA) Ate ?" ,"mv_chF","C",2 ,0,0,"G","NaoVazio() .And. mv_par15>=mv_par13","SM0"," ","N","mv_par15")
		PutSx1(cPerg,"16","Matricula(PARA)Ate?","Matricula(PARA)Ate?","Matricula(PARA)Ate?","mv_chG","C",10,0,0,"G","NaoVazio() .And. mv_par16>=mv_par14","QAA"," ","N","mv_par16")
		PutSx1(cPerg,"17","Data Transf    de ?","Data Transf    de? ","Data Transf    de ?","mv_chH","D",8 ,0,0,"G"," "         						  ,""   ," ","N","mv_par17")
		PutSx1(cPerg,"18","Data Transf   ate ?","Data Transf   ate ?","Data Transf   ate ?","mv_chI","D",8 ,0,0,"G","NaoVazio() .And. mv_par17<=mv_par18",""   ," ","N","mv_par18")
	Endif
Endif

RestArea(aArea)


Return Nil
