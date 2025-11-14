#INCLUDE "RWMAKE.CH"
#INCLUDE "GACR010.CH"  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGACR010   บ Autor ณCesar A. Bianchi    บ Data ณ  15/05/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Etiquetas para Livros (Codigo de barras.)                  บฑฑ
ฑฑบ          ณ Medida da Etiqueta: 2,54 X 6,67                            บฑฑ
ฑฑบ          ณ                     03 Etiquetas por linha.                บฑฑ
ฑฑบ          ณ                     10 Linhas por pagina.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGAC - Gestใo de Acervos                                บฑฑ
ฑฑฬออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.           บฑฑ
ฑฑฬอออออออออออออออัออออออออัออออออัอออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ PROGRAMADOR   ณ DATA   ณ BOPS ณ  MOTIVO DA ALTERACAO                  บฑฑ
ฑฑฬอออออออออออออออุออออออออุออออออุอออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบCesar A Bianchiณ27.05.08ณ145844ณAdequado ao layout do modelo Pimaco6180บฑฑ
ฑฑศอออออออออออออออฯออออออออฯออออออฯอออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function GACR010()
Local   cPerg    := 'GAC010'
Private oPrint
Private oFont

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarrega parametros MV utilizados pela ultima vezณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !Pergunte(cPerg,.T.) 
	Return()
Endif
                            
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInterface escolha Impressoraณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oPrint:= TMSPrinter():New(STR0003) 
if !oPrint:Setup()
	Return
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine fontes dos objetos de relatorioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oFont := TFont():New("Courier New" ,08,08,,.F.,,,,.T.,.F.)
oPrint:startPage()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcessa o desenvolvimento do Relatorioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Processa( { |lEnd| RunReport() } , "Imprimindo c๓digos de barra..." )


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVisualiza em tela ap๓s o final da impressใoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oPrint:Preview()                               

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณRUNREPORT บ Autor ณ Fernando Salvatori บ Data ณ  03/03/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GACR010                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Static Function RunReport()
Local cArqTrb    := CriaTrab( , .F. )
Local nTamRegua  := 0  //Indice para utilizacao dentro da Regua de processamento.
Local nItens     := 1                                                            
Local nLin1      := 300
Local nLin2      := 320
Local nLinBar    := 2.6
Local nColunaBar := 2.1
Local nColunaSay := 140
Local nSpace     := 26


If !ProcReg(cArqTrb)
	dbSelectArea(cArqTrb)
	(cArqTrb)->(dbCloseArea())
	Return Nil
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine o tamanho da regua de processamento                        ณ
//ณNใo utilizar RecCount() pois em area temporaria seu valor eh zero ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea(cArqTrb)   
(cArqTrb)->(dbGoTop())
While (cArqTrb)->(!Eof())
	nTamRegua++
    (cArqTrb)->(dbSkip())                                                
EndDo
ProcRegua(nTamRegua)

(cArqTrb)->(dbGoTop())	
While (cArqTrb)->(!EOF())
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSalta Linha ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤู
	If nColunaBar > 17.7
		nColunaSay := 140
		nColunaBar := 2.1
		nItens     += 1
		nLin1      += 290
		nLin2      += 290
		nLinBar    += 2.11
	EndIf

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSalta Paginaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤู	
	If nItens > 10
		nLin1 := 300
		nLin2 := 320
 		nItens   := 1
		nLinBar  := 2.6
		oPrint:endPage()
		oPrint:startPage()
	EndIf

				
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณImprime na Folhaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	oPrint:Say(nLin1,nColunaSay,PadC(AllTrim((cArqTrb)->TRB_TITULO),nSpace),oFont)
	oPrint:Say(nLin2,nColunaSay,PadC(AllTrim((cArqTrb)->TRB_EXEMPL),nSpace),oFont)
	MSBAR3("CODE128",nLinBar,nColunaBar,AllTrim((cArqTrb)->TRB_EXEMPL),oPrint, , , ,0.015,0.35, , ,"A",.F., , , )
    
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIncremento Proxima Colunaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nColunaBar += 7.1
	nColunaSay += 835
	(cArqTrb)->(dbSkip())
	IncProc()
	
EndDo                     
oPrint:endPage()
(cArqTrb)->(dbCloseArea())
dbSelectArea( "JM1" )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcReg   บAutor  ณFernando Salvatori  บ Data ณ  04/03/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processa os registros conforme configurados no parametro   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GACR010                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ProcReg(cArqTrb)
Local cQuery  := ""                                     // Var utilizada para montagem da Query

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a query para a selecao dos registros                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "select "
cQuery += " JM1.JM1_CHAMAD AS TRB_CHAMAD, JM1.JM1_DTAQUI AS TRB_DTAQUI, "
cQuery += " JM1.JM1_EXEMPL AS TRB_EXEMPL, JM0.JM0_PUBLIC AS TRB_PUBLIC, JM0.JM0_TITULO AS TRB_TITULO, "
cQuery += " JM0.JM0_TPPUBL AS TRB_TPPUBL "
cQuery += " from "
cQuery += RetSQLName("JM0") + " JM0, "
cQuery += RetSQLName("JM1") + " JM1 "
cQuery += " where "
cQuery += " 		JM0.JM0_FILIAL = '" + xFilial("JM0") + "' "
cQuery += " 	and JM1.JM1_FILIAL = '" + xFilial("JM1") + "' "
cQuery += " 	and JM1.JM1_DTAQUI BETWEEN '" + Dtos(MV_PAR01) + "' and '" + Dtos(MV_PAR02) + "' "
cQuery += " 	and JM1.JM1_EXEMPL BETWEEN '" + MV_PAR03 + "' and '" + MV_PAR04 + "' "
If JM1->( FieldPos("JM1_LOCACE") > 0 )
	cQuery += " 	and JM1.JM1_LOCACE BETWEEN '" + MV_PAR09 + "' and '" + MV_PAR10 + "' "   
EndIf	
cQuery += " 	and JM0.JM0_PUBLIC BETWEEN '" + MV_PAR05 + "' and '" + MV_PAR06 + "' "
cQuery += " 	and JM0.JM0_TPPUBL BETWEEN '" + MV_PAR07 + "' and '" + MV_PAR08 + "' "
cQuery += " 	and JM0.JM0_PUBLIC = JM1.JM1_PUBLIC "
cQuery += " 	and JM0.D_E_L_E_T_ = ' '"
cQuery += " 	and JM1.D_E_L_E_T_ = ' '"
cQuery += " order by TRB_EXEMPL"

cQuery := ChangeQuery( cQuery )
MemoWrite( "C:\GACR010.SQL", cQuery )

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
TCSetField( cArqTrb, "TRB_DTAQUI", "D", 8, 0 )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Checa se a consulta trouxe algum dado                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea( cArqTrb )
dbGoTop()
If Eof()
	MsgStop( STR0009 )//"Nใo foi encontrada nenhuma informa็ใo para este relat๓rio."
	Return .F.
Endif

Return .T.