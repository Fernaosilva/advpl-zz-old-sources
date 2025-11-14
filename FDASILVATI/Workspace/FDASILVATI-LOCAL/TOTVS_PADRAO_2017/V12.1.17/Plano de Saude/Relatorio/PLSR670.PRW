
#include "RWMAKE.CH"
#include "topconn.CH"

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддбдддддддбдддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSR670Ё Autor Ё Tulio Cesar             Ё Data Ё 01.11.00 Ё╠╠╠
╠╠цддддддддддеддддддддадддддддадддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Exportacao de Cartas de Cobranca para UNISOFT.             Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR670()                                                  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial.                              Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠ 
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддедддддддддддддеддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё          Ё      Ё             Ё                                       Ё╠╠╠
╠╠юддддддддддаддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSR670()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Recebe parametros...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! Pergunte("PLR670",.T.)
   Return
Endif   

PRIVATE cIntDe   := mv_par01
PRIVATE cIntAte  := mv_par02
PRIVATE cEmpDe   := mv_par03
PRIVATE cEmpAte  := mv_par04
PRIVATE nConsid  := mv_par05 // 1 Ativos, 2 Bloqueados, 3 Todos
PRIVATE cEmpresa := mv_par06
PRIVATE dData    := mv_par07
PRIVATE cEmpExc  := mv_par08
PRIVATE cDatExc  := mv_par09
PRIVATE _cNatura := mv_par10

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declara variaveis...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cVencto := Dtos(dData)
PRIVATE cDiaVen := Subs(cVencto,7,2)

PRIVATE cMesBas := Subs(cVencto,5,2)
PRIVATE cAnoBas := Subs(cVencto,1,4)

PRIVATE cMesAnt := ""
PRIVATE cAnoAnt := ""
PRIVATE cMesPos := ""
PRIVATE cAnoPos := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica qual mes e ano da parcela anterior a data de referencia...      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cMesBas == "01"
   cMesAnt := "12"
   If cAnoBas == "2000"
      cAnoAnt := "1999"
   Else
      cAnoAnt := Alltrim(Str(Val(cAnoBas) - 1))
   Endif
Else
   If Val(cMesBas)-1<10
      cMesAnt := "0" + Alltrim(Str(Val(cMesBas) - 1))   
   Else
      cMesAnt := Alltrim(Str(Val(cMesBas) - 1))      
   Endif 
   cAnoAnt := cAnoBas
Endif   

Private cVenAnt     := cAnoAnt+cMesAnt+cDiaVen
Private cDatBas
Private Trb
PRIVATE lAbortPrint := .F.                                                                       
PRIVATE nQtdCli     := 0
PRIVATE nQtdExc     := 0
PRIVATE oTempTRB
PRIVATE oTempTRB2
PRIVATE aStructSE1	:= {}
PRIVATE aFieldsSE1	:= {}
PRIVATE cWhere		:= ""

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria arquivo de onde sera gerado no arquivo de exportacao...             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCampos := {}
aadd(aCampos,{"CONTADOR"    ,"C",006,0})
aadd(aCampos,{"TIPREG  "    ,"C",001,0})
aadd(aCampos,{"RESTO   "    ,"C",206,0})

//--< CriaГЦo do objeto FWTemporaryTable >---
oTempTRB := FWTemporaryTable():New( "TRB" )
oTempTRB:SetFields( aCampos )
oTempTRB:AddIndex( "INDTRB",{ "CONTADOR","TIPREG" } )

if( select( "TRB" ) > 0 )
	TRB->( dbCloseArea() )
endIf

oTempTRB:Create()

DbSelectArea("SE1")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta filtro no arquivo de contas a receber de acordo com os parametros  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cWhere   := " where E1_FILIAL = '"+xFilial("SE1")+"'"
cWhere   += " and E1_CODINT >= '"+cIntDe+"' and E1_CODINT <= '"+cIntAte+"'"
cWhere   += " and E1_CODEMP >= '"+cEmpDe+"' and E1_CODEMP <= '"+cEmpAte+"'"
cWhere   += " and E1_VENCTO = '"+dtos(dData)+"' "
cWhere   += " and E1_SALDO > 0 "
cWhere   += " and E1_NATUREZ = '"+_cNatura+"'"
cWhere   += " and D_E_L_E_T_ = ' '"

aStructSE1 := SE1->( dbStruct() )
aFieldsSE1 := {}
aEval( aStructSE1,{ | x | aadd( aFieldsSE1,x[ 1 ] ) },1,len( aStructSE1 ) )

oTempSE1 := FWTemporaryTable():New( "TEMPSE1" )
oTempSE1:SetFields( aStructSE1 )
oTempSE1:AddIndex( "INDSE1",StrTokArr( SE1->( indexKey( 14 ) ),"+" ) ) //FILIAL+CODINT+CODEMP+MATRIC+ANOBASE+MESBASE

if( select( "TEMPSE1" ) > 0 )
	TEMPSE1->( dbCloseArea() )
endIf
		
oTempSE1:Create()
oTempSE1:InsertSelect( RetSqlName( "SE1" ),aFieldsSE1 )
MPSysOpenQuery( "select * from " + oTempSE1:GetRealName() + cWhere,'QRYSE1' )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta segundo arquivo de trabalho...                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde( { || Plr670Trab() } ) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Executa funcao para efetuar a exportacao...                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde( { || Plr670Imp() } ) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exportacao concluida. Fecho areas abertas...                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
if( select( "cTrab2" ) )
	oTempTRB2:delete()
endIf

if( select( "TEMPSE1" ) )
	oTempSE1:delete()
endIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorno da funcao.                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё Plr670Imp Ё Autor Ё Tulio Cesar          Ё Data Ё 05.07.00 Ё╠╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Exportacao de Cartas Cobranca Padrao UNISOFT               Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Plr670Imp()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis da rotina...                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL nCont    := 1        
LOCAL nVlrTot  := 0
LOCAL nQtdReg  := 0
LOCAL pCep     := PesqPict("SA1","A1_CEP")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta registro tipo "1" - Cabecalho do arquivo de remessa...             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
c01Cont    := StrZero(nCont++,6)
c01Tipo    := "0"
c01Data    := dtoc(dDataBase) 
c01Emp     := cEmpresa
c01Linha   := c01Data+c01Emp

Trb->(DbAppend())
Trb->CONTADOR := c01Cont
Trb->TIPREG   := c01Tipo
Trb->RESTO    := c01Linha
Trb->(DbUnLock())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da nevagacao pelos titulos selecionados...                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
QRYSE1->(DbGoTop())

While ! QRYSE1->(Eof())
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Acumuladores...                                                          Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      nQtdReg ++
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe mensagem...                                                        Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      MsProcTXT("Processando... "+QRYSE1->(E1_CODINT+E1_CODEMP+E1_MATRIC))
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Para cada titulo lido posiciono no segundo arquivo de trabalho...        Ё
      //Ё Se a parcela anterior estiver em aberto nao imprimo registro...          Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      cTrab2->(DbSetOrder(1))
      If cTrab2->(DbSeek(QRYSE1->(E1_CODINT+E1_CODEMP+E1_MATRIC)))
         If cTrab2->SALDO > 0
            QRYSE1->(DbSkip())
            Loop
         Endif
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Para cada titulo lido posiciono no arquivo de contratos...               Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BA3->(DbSetOrder(1))
      If ! BA3->(DbSeek(xFilial("BA3")+QRYSE1->(E1_CODINT+E1_CODEMP+E1_MATRIC)))
         MsgStop("Contrato do Titulo "+QRYSE1->(E1_PREFIXO+E1_NUM+E1_PARCELA)+" Invalido. Verifique")
      Else
         cDatBas := BA3->BA3_DATBAS
         //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
         //Ё Se o usuario tiver menos de um mes de plano nao imprimo registro...      Ё
         //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
         If (dDataBase - BA3->BA3_DATBAS) < 30
            QRYSE1->(DbSkip())
            Loop
         Endif
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Para cada titulo lido posiciono no cliente...                            Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      SA1->(DbSetOrder(1))
      If ! SA1->(DbSeek(xFilial("SA1")+BA3->(BA3_CODCLI+BA3_LOJA)))
         MsgStop("Cliente do Titulo "+QRYSE1->(E1_PREFIXO+E1_NUM+E1_PARCELA)+" Invalido. Verifique")
      Endif   
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Para cada titulo lido posiciono no titular...                            Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BA1->(DbSetOrder(2))
      If ! BA1->(DbSeek(xFilial("BA1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)))
         MsgStop("Titular do Contrato "+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+" Invalido. Verifique")
      Endif   
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Verifica situacao do contrato avaliando de acordo com o parametro...     Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If     nConsid == 1 // Somente ativos
             If ! Empty(BA3->BA3_MOTBLO)
                QRYSE1->(DbSkip())
                Loop
             Endif
      ElseIf nConsid == 2 // Somente Bloqueados
             If Empty(BA3->BA3_MOTBLO)
                QRYSE1->(DbSkip())
                Loop
             Endif
      Endif          
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Monta registro tipo "1" - dados do titulo e do cliente...                Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      c02Cont   := StrZero(nCont++,6)
      c02Tipo   := "1"
      c02TipReg := BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)
      c02Nome   := Subs(SA1->A1_NOME,1,30)

      c02Aux    := AllTrim(SA1->A1_END) // +Space(01)+AllTrim(SA1->A1_YNR_END)+Space(01)+AllTrim(SA1->A1_YCOMEND)
      c02Ender  := Subs(c02Aux + Space(40),1,40)
      If Len(c02Ender) < 40
         c02Ender := c02Ender+Space(40-Len(c02Ender))
      Endif   
      
      c02Bairro := Subs(SA1->A1_BAIRRO,1,15)
      c02Cep    := TransForm(SA1->A1_CEP,pCep)
      c02Cidade := Subs(SA1->A1_MUN,1,15)
      c02Estado := SA1->A1_EST
      
      c02Linha  := c02TipReg+c02Nome+c02Ender+c02Bairro+c02Cep+c02Cidade+c02Estado
      
      Trb->(DbAppend())
      Trb->CONTADOR := c02Cont
      Trb->TIPREG   := c02Tipo
      Trb->RESTO    := c02Linha
      Trb->(DbUnLock())
      
      nQtdCli ++
  
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Contador de registros para empresa = a informada no parametro mv_par08...Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If Substr(Subs(TRB->RESTO,01,13),4,4) == cEmpExc .And. cDatBas <= cDatExc
         nQtdExc ++
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Monta registro tipo "2" - dados dos titulos...                           Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      cChave    := QRYSE1->(E1_FILIAL+E1_CODINT+E1_CODEMP+E1_MATRIC)
      
      While ! QRYSE1->(Eof()) .And. QRYSE1->(E1_FILIAL+E1_CODINT+E1_CODEMP+E1_MATRIC) == cChave
            c03Cont  := StrZero(nCont++,6)
            c03Tipo  := "2"
            c03Mes   := QRYSE1->E1_MESBASE
            c03Ano   := QRYSE1->E1_ANOBASE
            c03Venc  := dToC(StoD(QRYSE1->E1_VENCTO))
            cValor   := Str(QRYSE1->E1_VALOR,10,2)
            cValor   := StrTran(cValor,".","")
            cVlr     := Subs(cValor,1,08)
            cDec     := Subs(cValor,09,2)
            cValor   := StrZero(Val(cVlr+cDec),10)
            
            c03Linha := c03Mes+c03Ano+c03Venc+cValor
            
            Trb->(DbAppend())
            Trb->CONTADOR := c03Cont
            Trb->TIPREG   := c03Tipo
            Trb->RESTO    := c03Linha
            Trb->(DbUnLock())
            
            nVlrTot += QRYSE1->E1_VALOR

      QRYSE1->(DbSkip())
      Enddo
      
Enddo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Trailler.                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
c06Cont    := StrZero(nCont++,6)
c06Tipo    := "9" 
c06TotCont := StrZero(nQtdCli,6)

cValor     := Str(nVlrTot,10,2)
cValor     := StrTran(cValor,".","")
cVlr       := Subs(cValor,1,08)
cDec       := Subs(cValor,09,2)
cValor     := StrZero(Val(cVlr+cDec),10)
c06VlrTot  := cValor

c06Linha   := c06TotCont+c06VlrTot

Trb->(DbAppend())
Trb->CONTADOR := c06Cont
Trb->TIPREG   := c06Tipo
Trb->RESTO    := c06Linha
Trb->(DbUnLock())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Gera arquivo em disco...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nQtdCli > 0
   If mv_par11 = 1	// Emite o relatorio
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Imprimir aviso de cobranca...                                            Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      MsAguarde( { || Plr670Cart() } ) 
   Else
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Apresento mensagem se existe registros da empresa excessao...            Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If nQtdExc > 0
         If ! MsgYesNo("A T E N C A O !!!  -  Existem "+Alltrim(Str(nQtdExc))+" registros da empresa "+cEmpExc+", Deseja gerar arquivo para estes registros? Se escolher nao, o sistema ira gerar arquivo normal e depois nao esqueca de imprimir os registro da empresa "+cEmpExc+".")
            //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Verifico se existe algum registro com a empresa excessao e deleto do arquivo de trabalho...   Ё
            //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            MsAguarde( { || DelRegTrb() } ) 
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Grava arquivo texto...                                                   Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            cFileDest := "UNISCART.TXT"
            DbSelectArea("TRB")
            Copy To &cFileDest SDF     
            MsgStop("Arquivo "+cFileDest+" Gerado Com Sucesso !!!")
         Else
            //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё  Deleto todos os registros exceto da empresa excessao do arquivo de trabalho...               Ё
            //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            MsAguarde( { || DelRegExc() } ) 
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Grava arquivo texto...                                                   Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            cFileDest := "UNISEXCE.TXT" 
            DbSelectArea("TRB")
            Copy To &cFileDest SDF     
            MsgStop("Arquivo "+cFileDest+" Gerado Com Sucesso !!!")
         Endif
      Else
         //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
         //Ё Verifico se existe algum registro com a empresa excessao e deleto do arquivo de trabalho...   Ё
         //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
         MsAguarde( { || DelRegTrb() } ) 
         //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
         //Ё Grava arquivo texto...                                                   Ё
         //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
         cFileDest := "UNISCART.TXT"
         DbSelectArea("TRB")
         Copy To &cFileDest SDF     
         MsgStop("Arquivo "+cFileDest+" Gerado Com Sucesso !!!")
      Endif
   Endif
Else
   MsgStop("Nao existem registros para o parametro especificado.")
Endif 

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha area de trabalho...                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
if( select( "QRYSE1" ) > 0 )
	QRYSE1->( dbCloseArea() )
endIf

if( select( "TRB" ) > 0 )
	oTempTRB:delete()
endIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё Plr670CartЁ Autor Ё Guilherme Brunoro    Ё Data Ё 02.04.01 Ё╠╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Imprime carta de cobranca                                  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Plr670Cart()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE nQtdLin     := 58
PRIVATE cNomeProg   := "PLSR670"
PRIVATE nCaracter   := 15
PRIVATE nColuna     := 16
PRIVATE nLimite     := 80
PRIVATE cTamanho    := "P"
PRIVATE cTitulo     := "Relatorio de carta de cobranca"
PRIVATE cDesc1      := "Relatorio de carta de cobranca"
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cCabec1     := ""
PRIVATE cCabec2     := ""
PRIVATE cAlias      := "SE1"
PRIVATE cRel        := "PLSR670"
PRIVATE nLi         := 10
PRIVATE m_pag       := 1
PRIVATE aReturn     := { "", 1,"", 1, 1, 1, "",1 } // 'Zebrado' , 'Administracao'
PRIVATE aOrdens     := {"",""}
PRIVATE lDicion     := .F.
PRIVATE lCompres    := .F.
PRIVATE lCrystal    := .F.
PRIVATE lFiltro     := .F.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama SetPrint                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRel   := SetPrint(cAlias,cRel,"",@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrdens,lCompres,cTamanho,{},lFiltro,lCrystal)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se foi cancelada a operacao                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nLastKey  == 27
   Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Recebe parametros                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura Impressora                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetDefault(aReturn,cAlias)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta RptStatus...                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde( {|| Plr670PCar() }  , "" , "" , .T. ) // 'Aguarde. Processando...'
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё Plr670PCarЁ Autor Ё Guilherme Brunoro    Ё Data Ё 02.04.01 Ё╠╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Monta relatorio                                            Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Plr670PCar()

LOCAL   lExc     := .F.
Local nLinha := 01
PRIVATE cObs     := "CARTSMS.TXT"
//PRIVATE nLinha   := 01
PRIVATE wArq     := MemoRead(cObs)
PRIVATE wLinhas  := MLCount(wArq,98) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se existe registros da empresa excessao...                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nQtdExc > 0
   If MsgYesNo("Imprimir somente empresa "+cEmpExc+" ?")
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Imprimir aviso de cobranca...                                            Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      lExc     := .T.
   Endif
Endif

TRB->(DbGoTop())

While ! TRB->(Eof())
      
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe mensagem...                                                        Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      MsProcTXT("Imprimindo... ")
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Verifica se foi abortada a impressao...                            Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If Interrupcao(lAbortPrint)
         Exit
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Se somente registros da empresa excessao...                              Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If lExc
         If TRB->TIPREG == '1'
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Para cada registro lido posiciono no arquivo de contratos...             Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             BA3->(DbSetOrder(1))
             If ! BA3->(DbSeek(xFilial("BA3")+Subs(TRB->RESTO,01,13)))
                  MsgStop("Contrato do Titulo "+Subs(TRB->RESTO,01,13)+" Invalido. Verifique")
             Else
                  cDatBas := BA3->BA3_DATBAS
             Endif
             If ! (Substr(Subs(TRB->RESTO,01,13),4,4) == cEmpExc .And. cDatBas <= cDatExc)
                TRB->(DbSkip())
                Loop
             Endif
         Endif
         If TRB->TIPREG == '2'
             While ! TRB->(Eof()) .And. TRB->TIPREG   == '2'
                   TRB->(DbSkip())
             Enddo
             Loop
         Endif
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Verifica os tipos de registros...                                  Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If     TRB->TIPREG   == '0'
             TRB->(DbSkip())
             Loop
      Endif      
  
      If     TRB->TIPREG   == '1'                               
             @ 5, 5 pSay "Data de Emissao: " + DTOC(dDataBase) //Data de Emissao
             nLi ++     
             @ nLi, nColuna pSay Subs(TRB->RESTO,14,29) //nome  
             nLi ++     
             @ nLi, nColuna pSay Subs(TRB->RESTO,44,39) //endereco
             nLi ++     
             @ nLi, nColuna pSay Subs(TRB->RESTO,84,15) //bairro
             nLi ++     
             @ nLi, nColuna pSay Subs(TRB->RESTO,108,17) //CIDADE+ESTADO
             nLi ++     
             @ nLi, nColuna pSay Subs(TRB->RESTO,99,09) //CEP  
             nLi := nLi + 3
             @ nLi, nColuna pSay "Matricula: " + Subs(TRB->RESTO,01,13)  //MATRIC  
             
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Para cada registro lido posiciono no arquivo de contratos...             Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             BA3->(DbSetOrder(1))
             If ! BA3->(DbSeek(xFilial("BA3")+Subs(TRB->RESTO,01,13)))
                  MsgStop("Contrato do Titulo "+Subs(TRB->RESTO,01,13)+" Invalido. Verifique")
             Else
                  cDatBas := BA3->BA3_DATBAS
             Endif
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Tratamento para excessoes, contidas nos parametros: cEmpExc e cDatExc... Ё
             //Ё Incluida dia 08/08/2001, a pedido da Patricia...                         Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             If  !Empty(cEmpExc) .And. !Empty(cDatExc)
                 If Substr(Subs(TRB->RESTO,01,13),4,4) == cEmpExc .And. cDatBas <= cDatExc
                    cObs     := "CARTSM2.TXT"
                    nLinha   := 01
                    wArq     := MemoRead(cObs)
                    wLinhas  := MLCount(wArq,98) 
                 Else
                    cObs     := "CARTSMS.TXT"
                    nLinha   := 01
                    wArq     := MemoRead(cObs)
                    wLinhas  := MLCount(wArq,98) 
                 Endif
             Else
                 cObs     := "CARTSMS.TXT"
                 nLinha   := 01
                 wArq     := MemoRead(cObs)
                 wLinhas  := MLCount(wArq,98) 
             Endif
             TRB->(DbSkip())
      Endif       

      If     TRB->TIPREG   == '2'
             nLi := nLi + 2    
             @ nLi, nColuna pSay "PARCELA  VENCIMENTO  VALOR DO TITULO" 
             
             While ! TRB->(Eof()) .And. TRB->TIPREG   == '2'
                   PRIVATE pVlr    := "@E 999,999,999.99" 
                   
                   PRIVATE nVlrInt := Val(Subs(TRB->RESTO,15,08))
                   PRIVATE nVlrDec := Val(Subs(TRB->RESTO,23,02))
                   PRIVATE nValor  := nVlrInt+(nVlrDec*0.01)

                   nLi ++
                   @ nLi, nColuna pSay Subs(TRB->RESTO,01,02)+"-"+Subs(TRB->RESTO,03,04)+Space(02)+;
                                        Subs(TRB->RESTO,07,08)+ Space(05)+ Transform(nValor,pVlr)
                                        
                   TRB->(DbSkip())
             Enddo
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Imprime arquivo texto...                                           Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      nLi := nLi + 3
      If nLi > 20 
         For nLinha = 1 To wLinhas
             nLi ++
             @ nLi,nColuna pSay MemoLine(wArq,98,nLinha)
         Next
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Pula para proxima pagina...                                        Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      nLi := 10
      
      If     TRB->TIPREG   == '9'
             TRB->(DbSkip())
             Loop
      Endif
      
Enddo

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera impressao                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  aReturn[5] == 1
    Set Printer To
    Ourspool(cRel)
Endif

Return 


/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё Plr670TrabЁ Autor Ё Guilherme Brunoro    Ё Data Ё 12.03.01 Ё╠╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Criacao da segunda area de trabalho                        Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Plr670Trab()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta filtro para o segundo arquivo de trabalho                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := "SELECT *"
cSQL += " FROM " + RetSqlName("SE1")+" WHERE"
cSQL += " E1_FILIAL = '"+xFilial("SE1")+"'"
cSQL += " AND E1_CODINT >= '"+cIntDe+"' AND E1_CODINT <= '"+cIntAte+"'"
cSQL += " AND E1_CODEMP >= '"+cEmpDe+"' AND E1_CODEMP <= '"+cEmpAte+"'"
cSQL += " AND E1_MATRIC <> ' '"
cSQL += " AND '"+cVenAnt+"' = E1_VENCTO"
cSQL += " AND " + RetSqlName("SE1") + ".D_E_L_E_T_ =''"
cSQL += " ORDER BY E1_FILIAL,E1_CODINT,E1_CODEMP,E1_MATRIC,E1_ANOBASE,E1_MESBASE "

TCQUERY cSQL NEW Alias "TRB2"
dbSelectArea("TRB2")  

   aCampos   := {}
   aadd(aCampos,{"CODINT"     ,"C",03,0})
   aadd(aCampos,{"CODEMP"     ,"C",04,0})
   aadd(aCampos,{"MATRIC"     ,"C",06,0})
   aadd(aCampos,{"MESBASE"    ,"C",02,0})
   aadd(aCampos,{"ANOBASE"    ,"C",04,0})
   aadd(aCampos,{"SALDO"      ,"N",15,2})

	//--< CriaГЦo do objeto FWTemporaryTable >---
	oTempTRB2 := FWTemporaryTable():New( "cTrab2" )
	oTempTRB2:SetFields( aCampos )
	oTempTRB2:AddIndex( "INDTRB2",{ "CODINT","CODEMP","MATRIC","ANOBASE","MESBASE" } )
	
	if( select( "cTrab2" ) > 0 )
		cTrab2->( dbCloseArea() )
	endIf
	
	oTempTRB2:Create()
   
   TRB2->(dbgoTOP()) 
   While ! TRB2->(EOF())
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe mensagem...                                                        Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      MsProcTXT("Processando... "+cTrab2->CODEMP+cTrab2->MATRIC)
      
      RecLock("cTrab2",.T.)
      
      cTrab2->CODINT    :=  TRB2->E1_CODINT
      cTrab2->CODEMP    :=  TRB2->E1_CODEMP
      cTrab2->MATRIC    :=  TRB2->E1_MATRIC
      cTrab2->MESBASE   :=  TRB2->E1_MESBASE
      cTrab2->ANOBASE   :=  TRB2->E1_ANOBASE
      cTrab2->SALDO     :=  TRB2->E1_SALDO

      MsUnLock()
      TRB2->(dbSkip())
   Enddo

TRB2->(DBCloseArea()) 

Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё DelRegTrb Ё Autor Ё Guilherme Brunoro    Ё Data Ё 29.11.01 Ё╠╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Verifico se existe algum registro com a empresa excessao   Ё╠╠╠
╠╠Ё          Ё e deleto do arquivo de trabalho...                         Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function DelRegTrb()

LOCAL lDel

TRB->(DbGoTop())

While ! TRB->(Eof())
      
      lDel := .F.
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe mensagem...                                                        Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      MsProcTXT("Processando...")
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Verifica se foi abortado o processamento...                        Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If Interrupcao(lAbortPrint)
         Exit
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Verifica os tipos de registros...                                  Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If     TRB->TIPREG   == '0'
             TRB->(DbSkip())
             Loop
      Endif      
  
      If     TRB->TIPREG   == '1'                               
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Para cada registro lido posiciono no arquivo de contratos...             Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             BA3->(DbSetOrder(1))
             If ! BA3->(DbSeek(xFilial("BA3")+Subs(TRB->RESTO,01,13)))
                  MsgStop("Contrato do Titulo "+Subs(TRB->RESTO,01,13)+" Invalido. Verifique")
             Else
                  cDatBas := BA3->BA3_DATBAS
             Endif
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Tratamento para excessoes, contidas nos parametros: cEmpExc e cDatExc... Ё
             //Ё Deleto registro do tipo 1...                                             Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             If  !Empty(cEmpExc) .And. !Empty(cDatExc)
                 If Substr(Subs(TRB->RESTO,01,13),4,4) == cEmpExc .And. cDatBas <= cDatExc
                    Trb->(RecLock("Trb",.F.))
                    Trb->(DbDelete())
                    Trb->(MsUnLock())
                    lDel := .T.
                 Endif
             Endif
             TRB->(DbSkip())
      Endif       

      If     TRB->TIPREG   == '2' .And. lDel
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Tratamento para excessoes, contidas nos parametros: cEmpExc e cDatExc... Ё
             //Ё Deleto registro do tipo 2...                                             Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             While ! TRB->(Eof()) .And. TRB->TIPREG   == '2'
                    Trb->(RecLock("Trb",.F.))
                    Trb->(DbDelete())
                    Trb->(MsUnLock())
                    TRB->(DbSkip())
             Enddo
      Else
             If     Trb->TIPREG   == '2' .And. !lDel
                    Trb->(DbSkip())
             Endif
      Endif
      
      If     TRB->TIPREG   == '9'
             TRB->(DbSkip())
             Loop
      Endif
Enddo
Return() 

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё DelRegExc Ё Autor Ё Guilherme Brunoro    Ё Data Ё 11.01.02 Ё╠╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Deleto os registros que nao sao da empresa excessao        Ё╠╠╠
╠╠Ё          Ё do arquivo de trabalho trb0                                Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function DelRegExc()

LOCAL lDel

TRB->(DbGoTop())

While ! TRB->(Eof())
      
      lDel := .F.
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe mensagem...                                                        Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      MsProcTXT("Processando...")
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Verifica se foi abortado o processamento...                        Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If Interrupcao(lAbortPrint)
         Exit
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Verifica os tipos de registros...                                  Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If     TRB->TIPREG   == '0'
             TRB->(DbSkip())
             Loop
      Endif      
  
      If     TRB->TIPREG   == '1'                               
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Para cada registro lido posiciono no arquivo de contratos...             Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             BA3->(DbSetOrder(1))
             If ! BA3->(DbSeek(xFilial("BA3")+Subs(TRB->RESTO,01,13)))
                  MsgStop("Contrato do Titulo "+Subs(TRB->RESTO,01,13)+" Invalido. Verifique")
             Else
                  cDatBas := BA3->BA3_DATBAS
             Endif
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Tratamento para excessoes, contidas nos parametros: cEmpExc e cDatExc... Ё
             //Ё Deleto registro do tipo 1...                                             Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             If  !Empty(cEmpExc) .And. !Empty(cDatExc)
                 If Substr(Subs(Trb->RESTO,01,13),4,4) <> cEmpExc .Or. (Substr(Subs(Trb->RESTO,01,13),4,4) == cEmpExc .And. cDatBas > cDatExc)
                    Trb->(RecLock("Trb",.F.))
                    Trb->(DbDelete())
                    Trb->(MsUnLock())
                    lDel := .T.
                 Endif
             Endif
             TRB->(DbSkip())
      Endif       

      If     TRB->TIPREG   == '2' .And. lDel
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Tratamento para excessoes, contidas nos parametros: cEmpExc e cDatExc... Ё
             //Ё Deleto registro do tipo 2...                                             Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             While ! TRB->(Eof()) .And. TRB->TIPREG   == '2'
                    Trb->(RecLock("Trb",.F.))
                    Trb->(DbDelete())
                    Trb->(MsUnLock())
                    TRB->(DbSkip())
             Enddo
      Else
             If     Trb->TIPREG   == '2' .And. !lDel
                    Trb->(DbSkip())
             Endif
      Endif
      
      If     TRB->TIPREG   == '9'
             TRB->(DbSkip())
             Loop
      Endif
Enddo

Return()
