//|===============================================================================|
//| PROGRAMA  | PLSR191.PRW   | AUTOR | Walter Ferreira Júnior| DATA | 28/04/2011 |
//|===============================================================================|
//| DESCRIÇÃO | Funcao -  PLSR191()                                               |
//|           |           Relatório de Procedimentos por Finalidade               |                                
//|           |           Tabela BGY: Tipo de Paciente/Finalidade do Atendimento  |
//|===============================================================================|
//| MANUTENÇÃO|                                                                   |
//|===============================================================================|
//| DATA     | AUTOR                | DESCRIÇÃO                                   |
//|===============================================================================|
//|          |                      |                                             |
//|===============================================================================|
#Include "plsr181.ch"      // Criar novo arquivo para esse Include PLSR191
#Include "Protheus.ch"
#include "TopConn.ch"
#include "plsmger.ch"
#include "tcbrowse.ch"

Function PLSR191()

   Local oReport
   Local cPerg := "PLR191"

   AjustaSX1(cPerg)        //  Lê ou Cria Parâmetros na SX1 - Perguntas e Respostas
   Pergunte(cPerg,.F.)     // .T. ou .F. Habilita ou Desabilita Entrada de Parâmetros na Entrada
   oReport := ReportDef()  // Função com as definições do Relatório

   oReport:PrintDialog()   // Apresenta tela de impressão para o usuário

Return(Nil) //PLSR181W()

//|===============================================================================|
//| Função: ReportDef()                                            Data: 28/04/11 |
//|===============================================================================|
Static Function ReportDef()

   Local oReport
   Local oSection1,oSection2
   Local oCell
   Local oTotaliz

   oReport := TReport():New("PLSR191",STR0060,"PLR191", {|oReport| R191IMP(oReport)},STR0061)
   oReport:SetLandscape()                                        // Imprimir Relatório em Formato Paisagem
   oReport:SetPageFooter( 10  , {||oReport:printText(Mv_Par09)}) // Imprime mensagem Rodapé

   oSection1 := TRSection():New(oReport,STR0003, {"BD6"},{OemToAnsi(STR0004),OemToAnsi(STR0005)}) //"Prestadores"###"Data/Nome"###"Nome/Data"
   oSection1:SetHeaderBreak(.T.)	                             //Indica se cabecalho da secao sera impresso em cada quebra 
   oSection1:SetPageBreak(.T.)		                             //Indica quebra de pagina no final da secao
   oSection1:SetHeaderPage(.T.)    	                             //Indica que cabecalho da secao sera impresso no topo da pagina
   oSection1:SetHeaderSection(.F.)                               //Indica se cabecalho da secao sera impresso (padrao)

   // Agrupado por Prestador / Executor
   oCell := TRCell():New(oSection1,"BD7_CODRDA","TrbR161")                                                                //"Codigo RDA"
   oCell := TRCell():New(oSection1,"BD7_NOMRDA","TrbR161","",,30)                                                         //"Nome RDA"
   oCell := TRCell():New(oSection1,"_cMsg3",,"",,130,,{||_cMsg3:=AllTrim(MV_PAR06)+" "+cValToChar(MV_PAR07)})             //"Msg1 e Msg2"
   oCell := TRCell():New(oSection1,"_Emiss",,STR0006,,32,,{||_Emiss:=(STR0006+" "+DtoC(dDataBase))})                      //"Emissão"
   oCell := TRCell():New(oSection1,"cMesAno",,STR0007,,40,,{||cMesAno:=TrbR161->(STR0007+" "+BD7_MESPAG+" "+BD7_ANOPAG)}) //"Mes/Ano de Pgto"

   oSection2 := TRSection():New(oSection1,"=>",{"TrbR161"})
   oSection2:SetTotalInLine(.F.)
   oSection2:SetHeaderPage(.T.)
  
   // Inclusão de Colunas e suas Descrições- CAMED
   oCell := TRCell():New(oSection2,"MATRICULA","TrbR161","Matricula",,20)     //"Matrícula"
   oCell := TRCell():New(oSection2,"BD6_CODPEG","TrbR161","PEG",,15)          //"PEG"
   oCell := TRCell():New(oSection2,"BD6_NUMERO","TrbR161","Guia",,15)         //"Guia"   
   oCell := TRCell():New(oSection2,"BD7_NOMUSR","TrbR161","Beneficiario",,40) //"Beneficiario"
   oCell := TRCell():New(oSection2,"BD6_DESPRO","TrbR161","Evento",,30)       //"Desc. Proc. - Evento  
   oCell := TRCell():New(oSection2,"BD7_NOMRDA","TrbR161","Executor",,30)     //"Executor
   oCell := TRCell():New(oSection2,"BD7_DATPRO","TrbR161","Atendimento",,15)  //"Data Proced."
   oCell := TRCell():New(oSection2,"BD6_QTDPRO","TrbR161","Qtd","99",4)       //"Qtd Realizada"
   oCell := TRCell():New(oSection2,"BD7_VLRPAG","TrbR161","Valor Pago",,10)   //"Vlr. Pagto"
   oCell := TRCell():New(oSection2,"BGY_DESCRI","TrbR161","Finalidade",,47)   //"Finalidade do Procedimento"

   oTotaliz := TRFunction():new(oSection2:Cell("BD7_VLRPAG"),,"SUM",,"Total Vlr Pag","@E 999,999,999.99") //"Total Vlr Pag"

Return(oReport) //ReportDef()

//|===============================================================================|
//| Função: R191IMP()                                              Data: 28/04/11 |  
//|===============================================================================|
Static Function R191IMP(oReport) // Compõe o Código de Bloco

   Local oSection1 	:= oReport:Section(1)
   Local oSection2 	:= oReport:Section(1):Section(1)
   Local cOrder		:= "% ( ORDER BY BD6_CODRDA, BD7_NOMUSR, BD7_DATPRO ) %" 

   // Transforma parâmetros Range em expressão SQL
   MakeSqlExpr(oReport:uParam)

   //Validar resposta das Finalidade (MV_PAR08) ou na Cláusula "Where"
   //If MV_PAR08 == 1                        
   //   cGuiglo:= "% ( BD7_VLRGLO > 0) %"
   //Endif

   If oSection1:GetOrder() == 1
      cOrder:= "% BD6_CODRDA, BD7_DATPRO, BD7_NOMUSR %" 
   Else 
      cOrder:= "% BD6_CODRDA, BD7_NOMUSR, BD7_DATPRO %"
   Endif

   oSection1:BeginQuery()
   BeginSql alias "TrbR161" 
         SELECT BD7_CODEMP+BD7_MATRIC+BD7_TIPREG AS MATRICULA,
                BD6_CODPEG, // Peg
                BD6_NUMERO, // Guia
                BD7_NOMUSR, // Beneficiário     
                BD6_DESPRO, // Evento / Procedimento
                BD7_NOMRDA, // Executor / Prestador
                BD7_DATPRO, // Data Procedimento
                BD6_QTDPRO, // Quantidade
                BD7_VLRPAG, // Valor Pago
                BGY_DESCRI, // Finalidade do Atendimento
                BD6_CODRDA, // Códigoo do Prestador
                BD7_VLRAPR, BD7_VLRGLO, BD6_ORIMOV, BD7_CODTPA,
                BD7_CODPRO, BD7_CODRDA, BD7_MESPAG, BD7_ANOPAG, 
                BD7_CODUNM, BD6_CODOPE, BD6_CODLDP, BD6_VLRAPR,
                BD6_CODPAD, BD6_SEQUEN, BD7_CODPAD
         FROM %table:BD7% BD7      
              JOIN %table:BD6% BD6 ON  BD6.BD6_CODOPE = BD7.BD7_CODOPE
                                   AND BD6.BD6_CODLDP = BD7.BD7_CODLDP
                                   AND BD6.BD6_CODPEG = BD7.BD7_CODPEG
                                   AND BD6.BD6_NUMERO = BD7.BD7_NUMERO
                                   AND BD6.BD6_ORIMOV = BD7.BD7_ORIMOV
                                   AND BD6.BD6_CODPAD = BD7.BD7_CODPAD
                                   AND BD6.BD6_CODPRO = BD7.BD7_CODPRO
                                   AND BD6.BD6_SEQUEN = BD7.BD7_SEQUEN 
                                   AND BD6.BD6_FILIAL = %xFilial:BD6%
                                   AND BD6.%NotDel%   
              JOIN %table:BGY% BGY ON  BGY.BGY_CODTPA = BD7.BD7_CODTPA
                                   AND BGY.BGY_FILIAL = BD7.BD7_FILIAL
              JOIN %table:BAU% BAU ON  BAU.BAU_CODIGO = BD7.BD7_CODRDA
                                   AND BAU.BAU_FILIAL= %xFilial:BAU% // 'M SP  '  // %xFilial:BAU% - Cancelado Walter - Retorna 'M SP '' - Verificar
         /*
         --------------------------------------
         Está Comentado para Avaliação e Testes
         --------------------------------------
         WHERE BD7.BD7_FILIAL = %xFilial:BD7% 
         AND (BD7.%NotDel%)
         AND (BD7_CODOPE = %Exp:MV_PAR01%)
         AND (BD7_ANOPAG = %Exp:MV_PAR04%)
         AND (BD7_MESPAG = %Exp:MV_PAR05%)
         AND ( BD7_SITUAC = '1' ) // Situação Ativa
         AND ( BD7_FASE = '4' )   // Fase Faturada
         AND (BAU.%NotDel%)
         AND (BAU.BAU_CODIGO >= %Exp:MV_PAR02% AND BAU.BAU_CODIGO <= %Exp:MV_PAR03% )
         AND BD7.BD7_CODTPA = BGY.BGY_CODTPA //%Expr:MV_PAR08% - aVetor[i,2]
         */
         ORDER BY %Exp:cOrder% // Rever essa ordenação
   EndSql 

   oSection1:EndQuery()

   oSection2:SetParentQuery()
   oSection2:SetParentFilter({|G|("TrbR161")->BD6_CODRDA == G }, {||("TrbR161")->BD6_CODRDA}) 

   oSection1:Print() // processa as informacoes da tabela principal
   oReport:SetMeter(TrbR161->(LastRec()))

Return(Nil) //R191IMP(oReport)

//|===============================================================================|
// Função: AJUSTASX1()                                            Data:  28/04/11 |   
//|===============================================================================|
Static Function AjustaSX1(cPerg)

   Local aArea		:= GetArea()
   Local aRegs		:= {}
   Local i			:= 0
   Local j			:= 0
   Local lInclui	:= .F.

   Local aHelpPor	:= {}
   Local aHelpSpa	:= {}
   Local aHelpEng	:= {}

   // Cria grupo de perguntas PLR191
   cPerg	:= PADR("PLR191",6)

   aRegs	:= {}

   Aadd(aRegs,{cPerg,"01",STR0051,STR0051,"","MV_CH1","C",4,0,0,"G","NaoVazio() .AND. ExistCpo('BA0',mv_par01,1)","Mv_Par01","","","","0001","","","","","","","","","","","","","","","","","","","","","B89PLS","","","","9999",""}) //"Entidade"
   Aadd(aRegs,{cPerg,"02",STR0018,STR0018,"","MV_CH2","C",6,0,0,"G","","Mv_Par02","","","","","","","","","","","","","","","","","","","","","?","","","","BA0PLS",""})               //"Prestador De"
   Aadd(aRegs,{cPerg,"03",STR0017,STR0017,"","MV_CH3","C",6,0,0,"G","","Mv_Par03","","","","","","","","","","","","","","","","","","","","","","","","","BA0PLS",""})	               //"Prestador Ate"
   Aadd(aRegs,{cPerg,"04",STR0019,STR0019,"","MV_CH4","C",4,0,0,"G","Val(MV_PAR04) >= 1980","Mv_Par04","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Ano"
   Aadd(aRegs,{cPerg,"05",STR0020,STR0020,"","MV_CH5","C",2,0,0,"G","PlsVldMes()","Mv_Par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})           //"Mes"
   Aadd(aRegs,{cPerg,"06",STR0021,STR0021,"","MV_CH6","C",99,0,0,"G","","Mv_Par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})                     //"Msg Cabeçalho1"
   Aadd(aRegs,{cPerg,"07",STR0022,STR0022,"","MV_CH8","C",99,0,0,"G","","Mv_Par07","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})            //"Msg Cabeçalho2"
   Aadd(aRegs,{cPerg,"08",STR0048,STR0048,"","MV_CH9","C",99,0,0,"G","","Mv_Par08","","","","","","","","","","","","","","","","","","","","","","","","","B6FPLS","","",""})         //"Finalidade do Atendimento
   Aadd(aRegs,{cPerg,"09",STR0026,STR0026,"","MV_CHA","C",99,0,0,"G","","Mv_Par09","","","","","","","","","","","","","","","","","","","","","","","","","",""})                     //"Msg Rodapé"

   dbSelectArea("SX1")
   dbSetOrder(1)

   For i := 1 To Len(aRegs)

      lInclui := !dbSeek(cPerg + "    " + aRegs[i,2])

      if lInclui
         RecLock("SX1", lInclui)
         For j := 1 to FCount()
            If j <= Len(aRegs[i])
               FieldPut(j,aRegs[i,j])
            End
         Next
         MsUnlock()
      End
      
      aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
      
      if i == 1
        AADD(aHelpPor,STR0057) //"Informe neste parâmetro o código da  "
	    AADD(aHelpPor,STR0058) //"Empresa a ser considerado na"
        AADD(aHelpPor,STR0059) //"execução do processo."
		AADD(aHelpSpa,STR0057) //
		AADD(aHelpSpa,STR0058) //
		AADD(aHelpSpa,STR0059)
		AADD(aHelpEng,STR0057)
		AADD(aHelpEng,STR0058)
		AADD(aHelpEng,STR0059)
      ELSEIF i==2
		AADD(aHelpPor,STR0032) //"Selecione o Prestador inicial, caso    "
		AADD(aHelpPor,STR0033) //"queira utilizar o filtro por Prestador."
		AADD(aHelpSpa,STR0032)
		AADD(aHelpSpa,STR0033)
		AADD(aHelpEng,STR0032)
		AADD(aHelpEng,STR0033)

      ELSEIF i==3
		AADD(aHelpPor,STR0034) //"Selecione o Prestador final, caso      "
		AADD(aHelpPor,STR0035) //"queira utilizar o filtro por Prestador "
		AADD(aHelpSpa,STR0034)
		AADD(aHelpSpa,STR0035)
		AADD(aHelpSpa,STR0034)
		AADD(aHelpSpa,STR0035)

      ELSEIF i==4
		AADD(aHelpPor,STR0036) //"Informe neste parâmetro o ano a ser    "
		AADD(aHelpPor,STR0037) //"considerado na execução do processo    "
		AADD(aHelpSpa,STR0036)
		AADD(aHelpSpa,STR0037)
		AADD(aHelpEng,STR0036)
		AADD(aHelpEng,STR0037)
		
      ELSEIF i==5
		AADD(aHelpPor,STR0038) //"Informe neste parâmetro o mês a ser a  "
		AADD(aHelpPor,STR0039) //"ser considerado na execução do processo"
		AADD(aHelpSpa,STR0038)
		AADD(aHelpSpa,STR0039)
		AADD(aHelpEng,STR0038)
		AADD(aHelpEng,STR0039)
		
      ELSEIF i==6
		AADD(aHelpPor,STR0040) //"Informe neste parâmetro a msg 1 para   "
		AADD(aHelpPor,STR0041) //"exibir no cabeçalho                    "
		AADD(aHelpSpa,STR0040) 
		AADD(aHelpSpa,STR0041) 
		AADD(aHelpEng,STR0040) 
		AADD(aHelpEng,STR0041) 
      ELSEIF i==7
		AADD(aHelpPor,STR0042) //"Informe neste parâmetro a msg 2 para   "
		AADD(aHelpPor,STR0043) //"exibir no cabeçalho                    "
		AADD(aHelpSpa,STR0042)
		AADD(aHelpSpa,STR0043)
		AADD(aHelpEng,STR0042)   
		AADD(aHelpEng,STR0043)
      ELSEIF i==8
		AADD(aHelpPor,STR0049) //"Selecione este parametro para definir  "
		AADD(aHelpPor,STR0050) //"a Finalidade do Atendimento            "
		AADD(aHelpSpa,STR0049)
		AADD(aHelpSpa,STR0050)
		AADD(aHelpEng,STR0049)
		AADD(aHelpEng,STR0050)
      ELSEIF i==9	
		AADD(aHelpPor,STR0040) //"Informe neste parâmetro a msg para     "
		AADD(aHelpPor,STR0047) //"exibir no rodapé                       "
		AADD(aHelpSpa,STR0040) //"Informe en este parametro el msj.1 para"
		AADD(aHelpSpa,STR0047) //"mostrar en el pie de pagina"           "
		AADD(aHelpEng,STR0040) //"In this parameter, enter msg 1 to      "
		AADD(aHelpEng,STR0047) //"show in the footer.                    "
      ENDIF
        PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)
   Next

   RestArea(aArea)

Return() //AjustaSX1(cPerg)

//|===============================================================================|
//| Função: Finalid()         AUTOR: Walter Ferreira Júnior    |DATA | 28/04/2011 |
//|===============================================================================|
//| DESCRIÇÃO | Gera Browse Para Usuário Selecionar a(s) Finalidade(s)            |
//|           | do Atendimento. (MV_PAR08) - Solução 1 ( ListBox/CheckBox )       |
//|===============================================================================|
Function Finalid()

   Local cVar     := Nil
   Local oDlg     := Nil
   Local cTitulo  := "Finalidade do Atendimento"
   Local lMark    := .F.
   Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
   Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
   Local oChk     := Nil 

   Private lChk     := .F.
   Private oLbx := Nil
   Private aVetor := {}

   dbSelectArea("BGY")
   dbSetOrder(1)
   dbSeek(xFilial("BGY"))

   //|==================================================|
   //| Carrega Matriz com as Informções das Finalidades |
   //|==================================================|
   While !Eof() .And. BGY_FILIAL == xFilial("BGY")	
      aAdd( aVetor, { lMark, BGY_CODTPA, BGY_DESCRI })
      dbSkip()
   End   
   
   //|==================================================|
   //| Monta Browse para Usuário Selecionar Finalidades |
   //|==================================================|
   If Len( aVetor ) == 0
      Aviso( cTitulo, "Não Existem Finalidades a Consultar", {"Ok"} )
      Return 
   End

   DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,500 PIXEL

   @ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
      "", "Cod", "Finalidade",;
      SIZE 230,095 OF oDlg PIXEL ON dblClick(aVetor[oLbx:nAt,1] := !aVetor[oLbx:nAt,1],oLbx:Refresh())

   oLbx:SetArray( aVetor )
   oLbx:bLine := {|| {Iif(aVetor[oLbx:nAt,1],oOk,oNo),; // .T. or .F.
                          aVetor[oLbx:nAt,2],;
                          aVetor[oLbx:nAt,3]}}

   @ 110,10 CHECKBOX oChk VAR lChk PROMPT "Selecionar Todos" SIZE 60,007 PIXEL OF oDlg ;
      ON CLICK(aEval(aVetor,{|x| x[1]:=lChk}),oLbx:Refresh())

   DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg
      ACTIVATE MSDIALOG oDlg CENTER

Return(aVetor)  // aVetor[oLbx:nAt,2] => Retorna o Código da Finalidade para Validação

//================================================================================|
// PROGRAMA  | Finalid_N.PRW | AUTOR | Walter Ferreira Júnior|  DATA | 28/04/2011 |
//================================================================================|
//| DESCRIÇÃO | Gera Browse Para Usuário Selecionar a(s) Finalidade(s)            |
//|           | do Atendimento. (MV_PAR08) - Solução 2 ( TcBrowse )               |
//|===============================================================================|
Function Finalid_N(cDado,lTela)

   Local oDlg
   Local oCritica
   Local cSQL
   Local nInd                     
   Local nPos
   Local nQtd		:= 0
   Local bChk		:= {|| nQtd := PLSCONT(aLista) }
   Local aLista    := {}
   Local aCriticas := {}
   Local nOpca     := 0
   Local bOK       := { || nOpca := K_OK, oDlg:End() }
   Local bCancel   := { || oDlg:End() }
   Default lTela   := .T.    
   
   //============================================================================
   // coloca vírgula no começo (caso tenha inicializador padrão)               
   //============================================================================
   cDado := AllTrim(cDado)
   If Subs(cDado,Len(cDado),1) != "," .And. cDado != ""
      cDado += ","
   EndIf

   //============================================================================
   // Carrega as Finalidades / Tipos de Pacientes
   //============================================================================ 
   cSql := " SELECT BGY_CODTPA AS Cod,BGY_DESCRI AS Descricao " 
   cSql += "   FROM "+BGY->( RetSQLName("BGY") )
   cSql += "  WHERE BGY_FILIAL = '" + xFilial("BGY") + "' "          
   cSql += "  	 AND D_E_L_E_T_ <> '*' "           
   cSql += "  	 ORDER BY BGY_CODTPA "          
   PLSQUERY(cSQL,"TRBBGY")

   While !TRBBGY->( Eof() )
      Aadd( aCriticas , { TRBBGY->COD,TRBBGY->Descricao } )
      TRBBGY->( DbSkip() )
   End
   TRBBGY->( DbCloseArea() )

   DbSelectArea("BA1") // Problema no bin por isso foi colocado a abertura desta area

   //============================================================================
   // Verifica as Finalidades
   //============================================================================
   If Len(aCriticas) == 0
      MsgAlert("Não Existem Finalidades para serem Exibidas")
      Return
   End

   For nInd := 1 To Len(aCriticas)
      Aadd( aLista , { aCriticas[nInd,1],aCriticas[nInd,2],If(aCriticas[nInd,1] $ cDado,.T.,.F.) } )
   Next

   If lTela

      DEFINE MSDIALOG oDlg TITLE "Finalidade do Atendimento" FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault()

         @ 020,012 SAY oSay PROMPT 'Selecione a(s) Finalidade(s) que Deve(m) ser Considerada(s) ou " T " para Selecionar Todos' SIZE 300,010 OF oDlg PIXEL COLOR CLR_HBLUE

         oCritica := TcBrowse():New( 035, 012, 330, 150,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
         
         oCritica:AddColumn(TcColumn():New("  T"		,{ || IF(aLista[oCritica:nAt,3],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },"@c",nil,nil,nil,015,.T.,.T.,nil,nil,nil,.T.,nil))
         
         oCritica:AddColumn(TcColumn():New("Cod."	,{ || OemToAnsi(aLista[oCritica:nAt,1]) },"@!",nil,nil,nil,020,.F.,.F.,nil,nil,nil,.F.,nil))		    //"Codigo"
         oCritica:AddColumn(TcColumn():New("Finalidades"	,{ || OemToAnsi(aLista[oCritica:nAt,2]) },"@C",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))	//"Finalidades do Atendimento"
         oCritica:SetArray(aLista)
         oCritica:bLDblClick := { || Eval(bChk) , Iif( nQtd<=20 .Or. aLista[oCritica:nAt,3] , aLista[oCritica:nAt,3] := IF(aLista[oCritica:nAt,3],.F.,.T.) , .F. ) }
                                                               
      ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar( oDlg,bOK,bCancel,.F.,{} )

   Else
      nOpca := K_OK
   End

   If nOpca == K_OK
      cDado := ""
      For nInd := 1 To Len(aLista)
          If aLista[nInd,3]
             cDado += aLista[nInd,1]+","
          Endif   
      Next
   End

   //============================================================================
   // Tira a vírgula do final                                                  
   //============================================================================
   If Subs(cDado,Len(cDado),1) == ","
      cDado := Subs(cDado,1,Len(cDado)-1)
   End                

Return(cDado) // PLSCRITIC(cDado,lTela)

//|===============================================================================|
//| Função: PLSCONT()                                              Data: 28/04/11 |
//|===============================================================================|
Static Function PLSCONT(aLista)

   Local nI
   Local nQtd := 0

   For nI := 1 To Len(aLista) 
      If aLista[nI,3] 
	     nQtd++
      End
   Next 

Return nQtd