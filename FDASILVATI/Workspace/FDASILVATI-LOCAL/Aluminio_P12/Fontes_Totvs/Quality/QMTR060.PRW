#INCLUDE "QMTR060.CH"
#INCLUDE "Protheus.CH"
#INCLUDE "Report.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QMTR060   ºAutor  ³Leandro Sabino      º Data ³  19/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rela‡ao de Padroes a Calibrar                              º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                            
Function QMTR060()
Local oReport

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros							³
	//³ mv_par01				// Periodo Inicial						³
	//³ mv_par02				// Periodo Final                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("QMR060",.F.) 
    oReport := ReportDef()
    oReport:PrintDialog()
Else
    QMTR060R3()	// Executa versão anterior do fonte
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef()   ³ Autor ³ Leandro Sabino   ³ Data ³ 18/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montar a secao				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QMTR060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local ctitulo   := OemToAnsi(STR0002) // "Padroes a Calibrar"
Local cDesc1	:= OemToAnsi(STR0001) // "Este programa ir  emitir o relat¢rio de padr”es a calibrar."
Local oSection1 

DEFINE REPORT oReport NAME "QMTR060" TITLE cTitulo PARAMETER "QMR060" ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1)
oReport:SetLandscape(.T.)

DEFINE SECTION oSection1 OF oReport TABLES "QM3" Title OemToAnsi(STR0007) //Padroes

DEFINE CELL NAME "QM3_PADRAO"  OF oSection1 ALIAS "QM3" 
DEFINE CELL NAME "QM3_REVPAD"  OF oSection1 ALIAS "QM3" 
DEFINE CELL NAME "QM3_DESCRI"  OF oSection1 ALIAS "QM3" 
DEFINE CELL NAME "QM3_DATAF"   OF oSection1 ALIAS "QM3" 
DEFINE CELL NAME "QM3_FREQAF"  OF oSection1 ALIAS "QM3" 
DEFINE CELL NAME "QM3_VALDAF"  OF oSection1 ALIAS "QM3" 

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrintReport   ³ Autor ³ Leandro Sabino   ³ Data ³ 19/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rela‡ao de Padroes a Calibrar 							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrintReport(ExpO1)  	     	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QMTR060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Static Function PrintReport(oReport) 
Local oSection1 := oReport:Section(1)
Local cStrAnt	:= ""
Local cindex    := ""  
Local cAliasQM3

#IFDEF TOP
	Local lTop := .F.
	If TcSrvType() != "AS/400"  
		lTop := .T.
	EndIf
#ELSE
	Local cQuery	:= ""
	lTop := .F.
#ENDIF 
               
dbSelectArea("QM3")
dbSetOrder(1)

#IFDEF TOP
If lTop
	MakeSqlExpr(oReport:uParam)

	cAliasQM3 := GetNextAlias()

	oSection1:BeginQuery()
    
	BeginSQL Alias cAliasQM3

	SELECT QM3.QM3_FILIAL,QM3.QM3_PADRAO,QM3.QM3_REVPAD,QM3.QM3_DESCRI,QM3.QM3_DATAF,QM3.QM3_FREQAF,QM3.QM3_VALDAF  
	       FROM %table:QM3% QM3
		   WHERE QM3.QM3_FILIAL = %xFilial:QM3% AND 
                 QM3.QM3_VALDAF BetWeen %Exp:mv_par01% AND  %Exp:mv_par02% AND 
		         QM3.%notDel% 
		   ORDER BY QM3_FILIAL,QM3_PADRAO,QM3_INVRPD
	EndSql	

	oSection1:EndQuery()

	While !oReport:Cancel() .And. &(cAliasQM3)->(!Eof())
	
		If !QMTR060Val(&(cAliasQM3+"->QM3_PADRAO"),&(cAliasQM3+"->QM3_REVPAD")) // Nao existe  uma revisaio maior que a atual?
			&(cAliasQM3)->(dbSkip())		
			Loop
	    EndIf
	    
		If QM3->QM3_PADRAO == cStrAnt
			&(cAliasQM3)->(dbSkip())             
			Loop
		Else
		   oSection1:Init()
		EndIf
	
		cStrAnt := QM3->QM3_PADRAO  
		
		oSection1:PrintLine()
		QM3->(dbSkip())
	Enddo
	oSection1:Finish()
	
Else
#ELSE

	MakeAdvplExpr(oReport:uParam)	
	
	cQuery	:= 'QM3_FILIAL=="'+xFilial("QM3")+ '"'
	cQuery  += ' .AND.DTOS(QM3_VALDAF) >= "'+DTOS(MV_PAR01)+'" .AND. DTOS(QM3_VALDAF) <= "'+DTOS(MV_PAR02)+'"'
    
	oSection1:SetFilter(cQuery,"QM3_FILIAL+QM3_PADRAO+QM3_INVRPD")
	
	cAliasQM3 := "QM3"
	
	While !oReport:Cancel() .And. QM3->(!Eof())

		If !QMTR060Val(QM3->QM3_PADRAO,QM3->QM3_REVPAD) // Nao existe  uma revisaio maior que a atual?
			QM3->(dbSkip())		
			Loop
	    EndIf
	    
		If QM3->QM3_PADRAO == cStrAnt
			QM3->(dbSkip())             
			Loop
		Else
		   oSection1:Init()
		EndIf
	
		cStrAnt := QM3->QM3_PADRAO

		oSection1:Cell("QM3_PADRAO"):SetValue(&(cAliasQM3+"->QM3_PADRAO"))
		oSection1:Cell("QM3_REVPAD"):SetValue(&(cAliasQM3+"->QM3_REVPAD"))
		oSection1:Cell("QM3_DESCRI"):SetValue(&(cAliasQM3+"->QM3_DESCRI"))
		oSection1:Cell("QM3_DATAF"):SetValue(&(cAliasQM3+"->QM3_DATAF")) 
		oSection1:Cell("QM3_FREQAF"):SetValue(&(cAliasQM3+"->QM3_FREQAF"))
		oSection1:Cell("QM3_VALDAF"):SetValue(&(cAliasQM3+"->QM3_VALDAF"))
		
		oSection1:PrintLine()
		QM3->(dbSkip())
	Enddo
	oSection1:Finish()
	    		
#ENDIF	

#IFDEF TOP
EndIf

	If TcSrvType() != "AS/400"
		dbSelectArea("QM3")
		dbSetOrder(01)
	Else	
#ENDIF         
		Set Filter To	
		RetIndex("QM3")
		dbClearInd()
		FErase(cIndex+OrdBagExt())
		dbCloseArea() 	
	
#IFDEF TOP      
	Endif 
#ENDIF         

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ QMTr060R3³ Autor ³ Alessandro B. Freire  ³ Data ³ 23.03.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rela‡ao de Padroes a Calibrar							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Qmtr060(void)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Qmtr060R3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1		:= OemToAnsi(STR0001) // "Este programa ir  emitir o relat¢rio de padr”es a calibrar."
Local cDesc2		:= ""
Local cDesc3		:= ""
Local cString		:="QM3"
Local wnrel   

PRIVATE titulo    := OemToAnsi(STR0002) // "Padroes a Calibrar"
PRIVATE cabec1 	:= OemToAnsi(STR0003) // "Padrao           Rev. Descricao                           Afericao Freq Validade"

PRIVATE cabec2 	:= ""
PRIVATE aReturn	:= {OemToAnsi(STR0004),1,OemToAnsi(STR0005),1,2,1,"",1} // "Zebrado"###"Administra‡„o" 
PRIVATE nomeprog	:="QMTR060"
PRIVATE nLastKey	:= 0
PRIVATE cPerg		:="QMR060"
PRIVATE cTamanho := "M"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas 							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("QMR060",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros							³
//³ mv_par01				// Periodo Inicial						³
//³ mv_par02				// Periodo Final                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT 						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:="QMTR060"
wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,cTamanho)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

RptStatus({|lEnd| MTr060Imp(@lEnd,wnRel,cString)},Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QMA070PAva³ Autor ³ Cicero Cruz           ³ Data ³ 13/05/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se existe uma  recvisão maior que a do padrao consi -³±±
±±³          ³ derado.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QMA070PAva(ExpC1,ExpC2)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Padrao                                              ³±±
±±³          ³ ExpC2 = Revisao                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QMTR060                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QMTR060Val(cPad,cRev)
Local lRet:=.T.
Local aArea	:= GetArea()

dbSelectArea("QM3")
dbSetOrder(1)
If DBSeek(xFilial("QM3")+cPad)
	If QM3->QM3_REVPAD > cRev
		lRet:=.F.
	Endif
EndIf   

RestArea( aArea )
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ MTr060IMP³ Autor ³ Alessandro B.Freire   ³ Data ³ 23.03.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime PADROES A CALIBRAR                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ MTr060IMP(lEnd,wnRel,cString) 							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd	  - Acao do Codeblock								  ³±±
±±³			 ³ wnRel   - T¡tulo do relat¢rio 							  ³±±
±±³			 ³ cString - Mensagem										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MTr060Imp(lEnd,wnRel,cString)

Local CbCont
Local CbTxt
Local cStrAnt	:= ""
Local cQuery	:= ""	
Local cIndex := ""
Local nIndex
Local cChave 
Local cFilterUser

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt 	:= SPACE(10)
cbcont	:= 0
li 		:= 80
m_pag 	:= 1

dbSelectArea("QM3")
dbSetOrder(1)

#IFDEF TOP
	If TCSrvType() != "AS/400"
		cChave := "QM3_FILIAL+QM3_PADRAO+QM3_INVRPD"
		cQuery := "SELECT QM3_FILIAL,QM3_PADRAO,QM3_REVPAD,QM3_INVRPD,QM3_DESCRI,QM3_DATAF,QM3_FREQAF,QM3_VALDAF " 
		cQuery += "FROM "+RetSqlName("QM3")+" "
		cQuery += "WHERE "
		cQuery += "QM3_FILIAL = '"			+xFilial("QM3")+	"' AND "
		cQuery += "QM3_VALDAF BetWeen '"	+ Dtos(mv_par01)+	"' AND '" + DtoS(mv_par02) +	"' AND "
		cQuery += "D_E_L_E_T_= ' ' "
		cQuery += " ORDER BY " + SqlOrder(cChave)
		cQuery := ChangeQuery(cQuery)
	
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.T.,.T.)
		TcSetField("TRB","QM3_VALDAF","D",8,0)
		TcSetField("TRB","QM3_DATAF","D",8,0)		
		dbSelectArea( "TRB" )
	Else		
#ENDIF
		// Cria estrutura baseado no QM3
		dbSelectArea( "QM3" )
		dbSetOrder( IndexOrd() )
		aStru := dbStruct()
		cFileWork := CriaTrab( aStru, .T. )
		cIndex	:= CriaTrab(nil,.F.) // nome de indice valido
		cChave	:= "QM3_FILIAL+QM3_PADRAO+QM3_INVRPD"			
		cQuery	:= 'QM3_FILIAL=="'+xFilial("QM3")+ '"'
		cQuery  += ' .AND.DTOS(QM3_VALDAF) >= "'+DTOS(MV_PAR01)+'" .AND. DTOS(QM3_VALDAF) <= "'+DTOS(MV_PAR02)+'"'

		USE &cFileWork ALIAS TRB EXCLUSIVE NEW
		IndRegua("TRB",cFileWork,cChave,,,"Selecionando")
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// ³ A IndRegua cria o indice e o coloca como corrente    ³
		// ³ Primeira selecao                                     ³
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IndRegua("QM3",cIndex,cChave,,cQuery,"Selecionando Registros. . .") //Selecionando Registros. . .
		nIndex := RetIndex("QM3") //Retorna o ultimo indice
		#IFNDEF TOP
			dbSetIndex(cIndex+OrdBagExt())
		#ENDIF	
		dbSetOrder(nIndex+1)	
		dbSelectArea("QM3")
		dbGoTop()
		
#IFDEF TOP
	Endif
#ENDIF	

SetRegua(RecCount())

#IFNDEF TOP
	While !QM3->(Eof())
		If RecLock("TRB",.T.)
			TRB->QM3_FILIAL	:= QM3->QM3_FILIAL
			TRB->QM3_PADRAO	:= QM3->QM3_PADRAO
			TRB->QM3_REVPAD	:= QM3->QM3_REVPAD
			TRB->QM3_DESCRI	:= QM3->QM3_DESCRI
			TRB->QM3_DATAF	:= QM3->QM3_DATAF
			TRB->QM3_FREQAF	:= QM3->QM3_FREQAF
			TRB->QM3_VALDAF	:= QM3->QM3_VALDAF 
			TRB->( MsUnlock() )
		EndIf
	
		 IF lEnd
			@Prow()+1,001 PSAY OemToAnsi(STR0006)	//"CANCELADO PELO OPERADOR"
			EXIT
		ENDIF
		QM3->(dbSkip())
	Enddo     
#ENDIF

Dbselectarea("QM3")
Dbsetorder(1)
dbgotop()

cFilterUser:= Iif(Type("cFilterUser") == "U", If(Type("aReturn[7]")=="U"," ", aReturn[7]), cFilterUser)

dbSelectArea( "TRB" )
dbGoTop()
While !TRB->(Eof())

	// Valida Padrao antes de imprimi-lo
	If !QMTR060Val(TRB->QM3_PADRAO,TRB->QM3_REVPAD) // Nao existe  uma revisaio maior que a atual?
		TRB->(dbSkip())		
		Loop
    EndIf
	If !Empty(cFilterUser) 
		If !QM3->(dbSeek(xFilial("QM3")+TRB->QM3_PADRAO+TRB->QM3_INVRPD)) // esta com filtro aplicado
			TRB->(dbSkip())
			Loop
		Endif	
    EndIf
	If TRB->QM3_PADRAO == cStrAnt
		TRB->(dbSkip())             
		Loop
	EndIf
	cStrAnt := TRB->QM3_PADRAO

	IF li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,ctamanho,IIF(aReturn[4]==1,15,18))
	End

/*
		  1 		2		  3		    4 		  5			6		  7 		8		  9			100
0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
Padrao              Rev.   Descricao                              Afericao      Freq      Validade
xxxxxxxxxxxxxxxx    xx     xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx    xx/xx/xxxx    xxxx      xx/xx/xxxx
*/                  

	@li,000 PSAY TRB->QM3_PADRAO
	@li,020 PSAY TRB->QM3_REVPAD
	@li,027 PSAY TRB->QM3_DESCRI
	@li,066 PSAY DTOC(TRB->QM3_DATAF)
	@li,080 PSAY TRB->QM3_FREQAF
	@li,090 PSAY DTOC(TRB->QM3_VALDAF)
	
	li++
	TRB->(dbSkip())
Enddo
	

Roda( cbCont, cbTxt, cTamanho )

Set Device To Screen

#IFDEF TOP      
	If TcSrvType() != "AS/400"
		dbSelectArea("TRB")
		dbCloseArea()
		dbSelectArea("QM3")
		dbSetOrder(01)
	Else	
#ENDIF         
		Set Filter To	
		RetIndex("QM3")
		dbClearInd()
		FErase(cIndex+OrdBagExt())
		dbCloseArea() 
		
		DbSelectArea("TRB")
		dbClearInd()
		FErase(cFileWork+GetDBExtension())
		FErase(cFileWork+IndexExt())		
		DbCloseArea()
		
#IFDEF TOP      
	Endif 
#ENDIF         


If aReturn[5] = 1
	Set Printer TO
	dbCommitall()
	ourspool(wnrel)
Endif

MS_FLUSH()



