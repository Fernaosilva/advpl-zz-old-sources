
#include "RWMAKE.CH" 
#include "Topconn.ch"
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддбдддддддбдддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PlsR680Ё Autor Ё Guilherme Brunoro       Ё Data Ё 05.03.01 Ё╠╠╠
╠╠цддддддддддеддддддддадддддддадддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Exportacao de Aviso de Debito para UNISOFT.                Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PlsR680()                                                  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial.                              Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё          Ё      Ё             Ё                                       Ё╠╠╠
╠╠юддддддддддаддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PlsR680()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Recebe parametros...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! Pergunte("PLR680",.T.)
   Return
Endif   

PRIVATE cIntDe   := mv_par01
PRIVATE cIntAte  := mv_par02
PRIVATE cEmpDe   := mv_par03
PRIVATE cEmpAte  := mv_par04
PRIVATE nConsid  := mv_par05 // 1 Ativos, 2 Bloqueados, 3 Todos
PRIVATE cEmpresa := mv_par06                       
PRIVATE nDias    := mv_par07
PRIVATE cEmpExc  := mv_par08
PRIVATE cDatExc  := mv_par09
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declara variaveis...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE dVencto := dDataBase - nDias
PRIVATE cVencto := Dtos(dVencto)
PRIVATE cDiaVen := Subs(cVencto,7,2)

PRIVATE cMesBas := Subs((cVencto),5,2)
PRIVATE cAnoBas := Subs((cVencto),1,4)

PRIVATE cMesAnt := ""
PRIVATE cAnoAnt := ""
PRIVATE cMesPos := ""
PRIVATE cAnoPos := ""
PRIVATE cDatBas := ""
PRIVATE cTrb
PRIVATE Trb0
PRIVATE lAbortPrint := .F.                                                                       
PRIVATE nQtdCli     := 0
PRIVATE nQtdExc     := 0

PRIVATE oTempTRB0
PRIVATE oTempTRB2
PRIVATE oTempTRB3
PRIVATE oTempTRB4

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

PRIVATE cVenAnt := cAnoAnt+cMesAnt+cDiaVen
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica qual mes e ano da parcela posterior a data de referencia...     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cMesBas == "12"
   cMesPos := "01"
   If cAnoBas == "1999"
      cAnoPos := "2000"
   Else
      cAnoPos := Alltrim(Str(Val(cAnoBas) + 1))
   Endif
Else
   If Val(cMesBas)+1<10
      cMesPos := "0" + Alltrim(Str(Val(cMesBas) + 1))   
   Else
      cMesPos := Alltrim(Str(Val(cMesBas) + 1))      
   Endif      
   cAnoPos := cAnoBas
Endif   

PRIVATE cVenPos := cAnoPos+cMesPos+cDiaVen
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria arquivo de onde sera gerado no arquivo de exportacao...             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCampos := {}
aadd(aCampos,{"CONTADOR"    ,"C",006,0})
aadd(aCampos,{"TIPREG  "    ,"C",001,0})
aadd(aCampos,{"RESTO   "    ,"C",206,0})

//--< CriaГЦo do objeto FWTemporaryTable >---
oTempTRB0 := FWTemporaryTable():New( "TRB0" )
oTempTRB0:SetFields( aCampos )
oTempTRB0:AddIndex( "INDTRB0",{ "CONTADOR","TIPREG" } )

if( select( "TRB0" ) > 0 )
	TRB0->( dbCloseArea() )
endIf

oTempTRB0:Create()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria arquivo para impressao do aviso de cobranca...                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCampos := {}
aadd(aCampos,{"MATRIC  "    ,"C",013,0})
aadd(aCampos,{"NOME    "    ,"C",030,0})
aadd(aCampos,{"ENDER   "    ,"C",040,0})
aadd(aCampos,{"BAIRRO  "    ,"C",015,0})
aadd(aCampos,{"CEP     "    ,"C",010,0})
aadd(aCampos,{"CIDADE  "    ,"C",015,0})
aadd(aCampos,{"ESTADO  "    ,"C",002,0})

//--< CriaГЦo do objeto FWTemporaryTable >---
oTempTRB4 := FWTemporaryTable():New( "TRB4" )
oTempTRB4:SetFields( aCampos )
oTempTRB4:AddIndex( "INDTRB4",{ "MATRIC" } )

if( select( "TRB4" ) > 0 )
	TRB4->( dbCloseArea() )
endIf

oTempTRB4:Create()

DbSelectArea("SE1")



//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta filtro no arquivo de contas a receber de acordo com os parametros  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := "SELECT *"
cSQL += " FROM " + RetSqlName("SE1")+" WHERE"
cSQL += " E1_FILIAL = '"+xFilial("SE1")+"'"
cSQL += " AND E1_CODINT >= '"+cIntDe+"' AND E1_CODINT <= '"+cIntAte+"'"
cSQL += " AND E1_CODEMP >= '"+cEmpDe+"' AND E1_CODEMP <= '"+cEmpAte+"'"
cSQL += " AND E1_MATRIC <> ' '"
cSQL += " AND '"+cVencto+"' = E1_VENCTO"
cSQL += " AND E1_SALDO > 0"                                                       
cSQL += " AND " + RetSqlName("SE1") + ".D_E_L_E_T_ =''"
cSQL += " ORDER BY E1_FILIAL,E1_CODINT,E1_CODEMP,E1_MATRIC,E1_ANOBASE,E1_MESBASE "

TCQUERY cSQL NEW Alias "TRB1"
dbSelectArea("TRB1")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta segundo arquivo de trabalho...                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde( { || Plr680Trb1() } ) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta terceiro arquivo de trabalho...                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde( { || Plr680Trb2() } ) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Executa funcao para efetuar a exportacao...                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde( { || Plr680Imp() } ) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exportacao concluida. Fecho areas abertas...                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TRB1->(DbCloseArea())     

if( select( "cTrab2" ) > 0 )
	oTempTRB2:delete()
endIf

if( select( "cTrab3" ) > 0 )
	oTempTRB3:delete()
endIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorno da funcao.                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё Plr680Imp Ё Autor Ё Tulio Cesar          Ё Data Ё 05.07.00 Ё╠╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Exportacao de Cartas Cobranca Padrao UNISOFT               Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Plr680Imp()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis da rotina...                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL nCont    := 1        
LOCAL nVlrTot  := 0
LOCAL nQtdReg  := 0
LOCAL pCep     := PesqPict("SA1","A1_CEP")  
LOCAL nAux     := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta registro tipo "1" - Cabecalho do arquivo de remessa...             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
c01Cont    := StrZero(nCont++,6)
c01Tipo    := "0"
c01Data    := dtoc(dDataBase) 
c01Emp     := cEmpresa
c01Linha   := c01Data+c01Emp

Trb0->(DbAppend())
Trb0->CONTADOR := c01Cont
Trb0->TIPREG   := c01Tipo
Trb0->RESTO    := c01Linha
Trb0->(DbUnLock())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da nevagacao pelos titulos selecionados...                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TRB1->(DbGoTop())  
cTrab2->(DbGoTop())
cTrab3->(DbGoTop())

While ! TRB1->(Eof())
      
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Acumuladores...                                                          Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      nQtdReg ++
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe mensagem...                                                        Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      MsProcTXT("Exportando registros... "+Str(nQtdReg,6))
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Para cada titulo lido posiciono no segundo arquivo de trabalho...        Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      cTrab2->(DbSetOrder(1))
      If cTrab2->(DbSeek(TRB1->(E1_CODINT+E1_CODEMP+E1_MATRIC)))
         If cTrab2->SALDO > 0
            TRB1->(DbSkip())
            Loop
         Endif
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Para cada titulo lido posiciono no terceiro arquivo de trabalho...       Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      cTrab3->(DbSetOrder(1))
      If cTrab3->(DbSeek(TRB1->(E1_CODINT+E1_CODEMP+E1_MATRIC)))
         If cTrab3->SALDO == 0
            TRB1->(DbSkip())
            Loop
         Endif
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Para cada titulo lido posiciono no arquivo de contratos...               Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BA3->(DbSetOrder(1))
      If ! BA3->(DbSeek(xFilial("BA3")+TRB1->(E1_CODINT+E1_CODEMP+E1_MATRIC)))
         MsgStop("Contrato do Titulo "+TRB1->(E1_PREFIXO+E1_NUM+E1_PARCELA)+" Invalido. Verifique")
      Else
         cDatBas := BA3->BA3_DATBAS
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Para cada titulo lido posiciono no cliente...                            Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      SA1->(DbSetOrder(1))
      If ! SA1->(DbSeek(xFilial("SA1")+BA3->(BA3_CODCLI+BA3_LOJA)))
         MsgStop("Cliente do Titulo "+TRB1->(E1_PREFIXO+E1_NUM+E1_PARCELA)+" Invalido. Verifique")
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
                TRB1->(DbSkip())
                Loop
             Endif
      ElseIf nConsid == 2 // Somente Bloqueados
             If Empty(BA3->BA3_MOTBLO)
                TRB1->(DbSkip())
                Loop
             Endif
      Endif          
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Monta registro tipo "2" - dados do titulo e do cliente...                Ё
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
      
      Trb0->(DbAppend())
      Trb0->CONTADOR := c02Cont
      Trb0->TIPREG   := c02Tipo
      Trb0->RESTO    := c02Linha
      Trb0->(DbUnLock())
      
      Trb4->(DbAppend())
      Trb4->MATRIC    := c02TipReg
      Trb4->NOME      := c02Nome
      Trb4->ENDER     := c02Ender
      Trb4->BAIRRO    := c02Bairro
      Trb4->CEP       := c02Cep
      Trb4->CIDADE    := c02Cidade
      Trb4->ESTADO    := c02Estado
      Trb4->(DbUnLock())

      nAux := nAux + 1
      
      nQtdCli ++
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Contador de registros para empresa = a informada no parametro mv_par08...Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If Substr(Subs(TRB0->RESTO,01,13),4,4) == cEmpExc .And. cDatBas <= cDatExc
         nQtdExc ++
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Monta registro tipo "3" - dados dos titulos...                           Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      cChave    := TRB1->(E1_FILIAL+E1_CODINT+E1_CODEMP+E1_MATRIC)
      
      While ! TRB1->(Eof()) .And. TRB1->(E1_FILIAL+E1_CODINT+E1_CODEMP+E1_MATRIC) == cChave
                                
            c03Cont  := StrZero(nCont++,6)
            c03Tipo  := "2"
            c03Mes   := TRB1->E1_MESBASE
            c03Ano   := TRB1->E1_ANOBASE
            c03Venc  := Alltrim(Subs(TRB1->E1_VENCTO,7,2))+"/"+Alltrim(Subs(TRB1->E1_VENCTO,5,2))+"/"+Alltrim(Subs(TRB1->E1_VENCTO,3,2))
            cValor   := Str(TRB1->E1_VALOR,10,2)
            cValor   := StrTran(cValor,".","")
            cVlr     := Subs(cValor,1,08)
            cDec     := Subs(cValor,09,2)
            cValor   := StrZero(Val(cVlr+cDec),10)
            
            c03Linha := c03Mes+c03Ano+c03Venc+cValor
            
            Trb0->(DbAppend())
            Trb0->CONTADOR := c03Cont
            Trb0->TIPREG   := c03Tipo
            Trb0->RESTO    := c03Linha
            Trb0->(DbUnLock())
            
            nVlrTot += TRB1->E1_VALOR

      TRB1->(DbSkip())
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

Trb0->(DbAppend())
Trb0->CONTADOR := c06Cont
Trb0->TIPREG   := c06Tipo
Trb0->RESTO    := c06Linha
Trb0->(DbUnLock())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Gera arquivo em disco...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nQtdCli > 0

   If mv_par10 = 1
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Imprimir aviso de cobranca...                                            Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      MsAguarde( { || Plr680Avis() } ) 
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
            cFileDest := "AVISCART.TXT" 
            DbSelectArea("TRB0")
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
            cFileDest := "AVISEXCE.TXT" 
            DbSelectArea("TRB0")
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
         cFileDest := "AVISCART.TXT" 
         DbSelectArea("TRB0")
         Copy To &cFileDest SDF     
         MsgStop("Arquivo "+cFileDest+" Gerado Com Sucesso !!!")
      Endif
   Endif
Else
   MsgStop("Nao existem registros para o parametro especificado.")
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Apaga os arquivos temporarios                                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
if( select( "TRB0" ) > 0 )
	oTempTRB0:delete()
endIf

if( select( "TRB4" ) > 0 )
	oTempTRB4:delete()
endIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return      

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё Plr680Trb1Ё Autor Ё Guilherme Brunoro    Ё Data Ё 12.03.01 Ё╠╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Criacao da segunda area de trabalho                        Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Plr680Trb1()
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
╠╠ЁFuncao    Ё Plr680Trb2   Ё Autor Ё Guilherme Brunoro    Ё Data Ё 12.03.01 Ё╠╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Criacao da terceira area de trabalho                       Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Plr680Trb2()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta filtro para o terceiro arquivo de trabalho                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := "SELECT *"
cSQL += " FROM " + RetSqlName("SE1")+" WHERE"
cSQL += " E1_FILIAL = '"+xFilial("SE1")+"'"
cSQL += " AND E1_CODINT >= '"+cIntDe+"' AND E1_CODINT <= '"+cIntAte+"'"
cSQL += " AND E1_CODEMP >= '"+cEmpDe+"' AND E1_CODEMP <= '"+cEmpAte+"'"
cSQL += " AND E1_MATRIC <> ' '"
cSQL += " AND '"+cVenPos+"' = E1_VENCTO"
cSQL += " AND " + RetSqlName("SE1") + ".D_E_L_E_T_ =''"
cSQL += " ORDER BY E1_FILIAL,E1_CODINT,E1_CODEMP,E1_MATRIC,E1_ANOBASE,E1_MESBASE "

PLSQuery(cSQL,"TRB3")
dbSelectArea("TRB3")  

   aCampos   := {}
   aadd(aCampos,{"CODINT"     ,"C",03,0})
   aadd(aCampos,{"CODEMP"     ,"C",04,0})
   aadd(aCampos,{"MATRIC"     ,"C",06,0})
   aadd(aCampos,{"MESBASE"    ,"C",02,0})
   aadd(aCampos,{"ANOBASE"    ,"C",04,0})
   aadd(aCampos,{"SALDO"      ,"N",15,2})

	//--< CriaГЦo do objeto FWTemporaryTable >---
	oTempTRB3 := FWTemporaryTable():New( "cTrab3" )
	oTempTRB3:SetFields( aCampos )
	oTempTRB3:AddIndex( "INDTRB3",{ "CODINT","CODEMP","MATRIC","ANOBASE","MESBASE" } )
	
	if( select( "cTrab3" ) > 0 )
		cTrab3->( dbCloseArea() )
	endIf
	
	oTempTRB3:Create()
   
   TRB3->(dbgoTOP()) 
   While ! TRB3->(EOF())
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe mensagem...                                                        Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      MsProcTXT("Processando... "+cTrab3->CODEMP+cTrab3->MATRIC)
      
      RecLock("cTrab3",.T.)
      
      cTrab3->CODINT    :=  TRB3->E1_CODINT
      cTrab3->CODEMP    :=  TRB3->E1_CODEMP
      cTrab3->MATRIC    :=  TRB3->E1_MATRIC
      cTrab3->MESBASE   :=  TRB3->E1_MESBASE
      cTrab3->ANOBASE   :=  TRB3->E1_ANOBASE
      cTrab3->SALDO     :=  TRB3->E1_SALDO

      MsUnLock()
      TRB3->(dbSkip())
   Enddo

TRB3->(DBCloseArea()) 

Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё Plr680AvisЁ Autor Ё Guilherme Brunoro    Ё Data Ё 16.03.01 Ё╠╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Imprime aviso de cobranca                                  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Plr680Avis()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE nQtdLin     := 58
PRIVATE cNomeProg   := "PlsR680"
PRIVATE nCaracter   := 15
PRIVATE nColuna     := 16
PRIVATE nLimite     := 80
PRIVATE cTamanho    := "P"
PRIVATE cTitulo     := "Relatorio de aviso de cobranca"
PRIVATE cDesc1      := "Relatorio de aviso de cobranca"
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cCabec1     := ""
PRIVATE cCabec2     := ""
PRIVATE cAlias      := "SE1"
PRIVATE cPerg       := ""
PRIVATE cRel        := "PlsR680"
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
cRel   := SetPrint(cAlias,cRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrdens,lCompres,cTamanho,{},lFiltro,lCrystal)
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
MsAguarde( {|| Plr680Prn() }  , "" , "" , .T. ) // 'Aguarde. Processando...'
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё Plr680Prn Ё Autor Ё Guilherme Brunoro    Ё Data Ё 16.03.01 Ё╠╠╠
╠╠цддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Monta relatorio                                            Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Plr680Prn()
Local nLinha := 01
LOCAL   lExc     := .F.
PRIVATE cObs     := "AVISSMS.TXT"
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

TRB4->(DbGoTop())

While ! TRB4->(Eof())
      
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe mensagem...                                                        Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      MsProcTXT("Imprimindo... "+TRB4->NOME)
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
         //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
         //Ё Para cada registro lido posiciono no arquivo de contratos...             Ё
         //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
         BA3->(DbSetOrder(1))
         If BA3->(DbSeek(xFilial("BA3")+TRB4->MATRIC))
            cDatBas := BA3->BA3_DATBAS
         Endif
         If ! (Subs(TRB4->MATRIC,4,4) == cEmpExc .And. cDatBas <= cDatExc)
            TRB4->(DbSkip())
            Loop
         Endif
      Endif

      nLi := nLi + 3
      @ nLi, nColuna pSay "Data de Emissao: " + dtoc(dDataBase)
      nLi ++     
      @ nLi, nColuna pSay Trb4->NOME
      nLi ++     
      @ nLi, nColuna pSay Trb4->ENDER
      nLi ++     
      @ nLi, nColuna pSay Trb4->BAIRRO
      nLi ++     
      @ nLi, nColuna pSay Trb4->(CIDADE+ESTADO)
      nLi ++     
      @ nLi, nColuna pSay Trb4->CEP  
      nLi := nLi + 3
      @ nLi, nColuna pSay "Matricula: " + Trb4->MATRIC                             
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Para cada registro lido posiciono no arquivo de contratos...             Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BA3->(DbSetOrder(1))
      If ! BA3->(DbSeek(xFilial("BA3")+Trb4->Matric))
         MsgStop("Contrato do Titulo "+TRB4->Matric+" Invalido. Verifique")
      Else
         cDatBas := BA3->BA3_DATBAS
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Tratamento para excessoes, contidas nos parametros: cEmpExc e cDatExc... Ё
      //Ё Incluida dia 08/08/2001, a pedido da Patricia...                         Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If  !Empty(cEmpExc) .And. !Empty(cDatExc)
          If Substr(Trb4->MATRIC,4,4) == cEmpExc .And. cDatBas <= cDatExc
             cObs     := "AVISSM2.TXT"
             nLinha   := 01
             wArq     := MemoRead(cObs)
             wLinhas  := MLCount(wArq,98) 
          Else
             cObs     := "AVISSMS.TXT"
             nLinha   := 01
             wArq     := MemoRead(cObs)
             wLinhas  := MLCount(wArq,98) 
          Endif
      Else
          cObs     := "AVISSMS.TXT"
          nLinha   := 01
          wArq     := MemoRead(cObs)
          wLinhas  := MLCount(wArq,98) 
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Imprime arquivo texto...                                           Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      nLi := nLi + 3
      For nLinha = 1 To wLinhas
          nLi ++
          @ nLi,nColuna pSay MemoLine(wArq,98,nLinha)
      Next
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Pula para proxima pagina...                                        Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      nLi := 10
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Acesso proximo registro da quebra...                               Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      TRB4->(DbSkip())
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

Trb0->(DbGoTop())

While ! Trb0->(Eof())
      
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
      If     Trb0->TIPREG   == '0'
             Trb0->(DbSkip())
             Loop
      Endif      
  
      If     Trb0->TIPREG   == '1'                               
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Para cada registro lido posiciono no arquivo de contratos...             Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             BA3->(DbSetOrder(1))
             If ! BA3->(DbSeek(xFilial("BA3")+Subs(Trb0->RESTO,01,13)))
                  MsgStop("Contrato do Titulo "+Subs(Trb0->RESTO,01,13)+" Invalido. Verifique")
             Else
                  cDatBas := BA3->BA3_DATBAS
             Endif
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Tratamento para excessoes, contidas nos parametros: cEmpExc e cDatExc... Ё
             //Ё Deleto registro do tipo 1...                                             Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             If  !Empty(cEmpExc) .And. !Empty(cDatExc)
                 If Substr(Subs(Trb0->RESTO,01,13),4,4) == cEmpExc .And. cDatBas <= cDatExc
                    Trb0->(RecLock("Trb0",.F.))
                    Trb0->(DbDelete())
                    Trb0->(MsUnLock())
                    lDel := .T.
                 Endif
             Endif
             Trb0->(DbSkip())
      Endif       

      If     Trb0->TIPREG   == '2' .And. lDel
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Tratamento para excessoes, contidas nos parametros: cEmpExc e cDatExc... Ё
             //Ё Deleto registro do tipo 2...                                             Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             While ! Trb0->(Eof()) .And. Trb0->TIPREG   == '2'
                    Trb0->(RecLock("Trb0",.F.))
                    Trb0->(DbDelete())
                    Trb0->(MsUnLock())
                    Trb0->(DbSkip())
             Enddo
      Else
             If     Trb0->TIPREG   == '2' .And. !lDel
                    Trb0->(DbSkip())
             Endif
      Endif
      
      If     Trb0->TIPREG   == '9'
             Trb0->(DbSkip())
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

Trb0->(DbGoTop())

While ! Trb0->(Eof())
      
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
      If     Trb0->TIPREG   == '0'
             Trb0->(DbSkip())
             Loop
      Endif      
  
      If     Trb0->TIPREG   == '1'                               
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Para cada registro lido posiciono no arquivo de contratos...             Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             BA3->(DbSetOrder(1))
             If ! BA3->(DbSeek(xFilial("BA3")+Subs(Trb0->RESTO,01,13)))
                  MsgStop("Contrato do Titulo "+Subs(Trb0->RESTO,01,13)+" Invalido. Verifique")
             Else
                  cDatBas := BA3->BA3_DATBAS
             Endif
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Tratamento para excessoes, contidas nos parametros: cEmpExc e cDatExc... Ё
             //Ё Deleto registro do tipo 1...                                             Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             If  !Empty(cEmpExc) .And. !Empty(cDatExc)
                 If Substr(Subs(Trb0->RESTO,01,13),4,4) <> cEmpExc .Or. (Substr(Subs(Trb0->RESTO,01,13),4,4) == cEmpExc .And. cDatBas > cDatExc)
                    Trb0->(RecLock("Trb0",.F.))
                    Trb0->(DbDelete())
                    Trb0->(MsUnLock())
                    lDel := .T.
                 Endif
             Endif
             Trb0->(DbSkip())
      Endif       

      If     Trb0->TIPREG   == '2' .And. lDel
             //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
             //Ё Tratamento para excessoes, contidas nos parametros: cEmpExc e cDatExc... Ё
             //Ё Deleto registro do tipo 2...                                             Ё
             //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
             While ! Trb0->(Eof()) .And. Trb0->TIPREG   == '2'
                    Trb0->(RecLock("Trb0",.F.))
                    Trb0->(DbDelete())
                    Trb0->(MsUnLock())
                    Trb0->(DbSkip())
             Enddo
      Else
             If     Trb0->TIPREG   == '2' .And. !lDel
                    Trb0->(DbSkip())
             Endif
      Endif
      
      If     Trb0->TIPREG   == '9'
             Trb0->(DbSkip())
             Loop
      Endif
Enddo

Return()
